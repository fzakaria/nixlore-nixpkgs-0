From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slipshow: 0.6.0 -> 0.7.0
Date: Mon, 01 Dec 2025 16:27:38 +0000
Message-ID: <466844.rc2577781866@nixpkgs.nixlore.dev>
In-Reply-To: <466844.rc2577688492@nixpkgs.nixlore.dev>
References: <466844@nixpkgs.nixlore.dev> <466844.rc2577688492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466844#discussion_r2577781866
X-GitHub-Login: eljamm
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

I believe it's to show that the port is configurable through `-p`. It's fine either way, really.
