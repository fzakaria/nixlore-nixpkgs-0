From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slipshow: 0.6.0 -> 0.7.0
Date: Tue, 02 Dec 2025 08:59:43 +0000
Message-ID: <466844.rc2580256334@nixpkgs.nixlore.dev>
In-Reply-To: <466844.rc2577764578@nixpkgs.nixlore.dev>
References: <466844@nixpkgs.nixlore.dev> <466844.rc2577764578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466844#discussion_r2580256334
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slipshow.nix b/nixos/tests/slipshow.nix
> @@ -25,11 +25,9 @@
>        start_all()
>  
>        # it may take around a minute to compile the file and serve it
> -      machine.succeed("slipshow serve /etc/slipshow/bbslides.md &>/dev/null &")
> +      machine.succeed("slipshow serve -p 6000 /etc/slipshow/bbslides.md &>/dev/null &")

We can add a `let port = 6000; in` for this.
