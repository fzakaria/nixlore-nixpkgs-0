From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Tue, 02 Dec 2025 00:00:11 +0000
Message-ID: <464143.rc2579120225@nixpkgs.nixlore.dev>
In-Reply-To: <464143.rc2566943431@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev> <464143.rc2566943431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#discussion_r2579120225
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  # Tests require the bd binary to be in PATH
> +  doCheck = false;
> +

Should be good now
