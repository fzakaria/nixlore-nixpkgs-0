From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Fri, 03 Oct 2025 23:42:22 +0000
Message-ID: <448244.rc2403579854@nixpkgs.nixlore.dev>
In-Reply-To: <448244.rc2402770590@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.rc2402770590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2403579854
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ SDL2 ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  cmakeBuildType = "RelWithDebInfo";

Indeed it worked fine with default so I removed it.
