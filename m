From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sat, 21 Mar 2026 01:20:03 +0000
Message-ID: <460845.rc2968623750@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2590597899@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2590597899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2968623750
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "microhs";
> +  version = "${microhs-src.version}-hugs";
> +
> +  inherit (microhs-src) src;
> +
> +  patches = [ patches/hugs.patch ];
> +
> +  buildPhase = ''

Replaced with `dontBuild` as per a suggestion in another review comment.
