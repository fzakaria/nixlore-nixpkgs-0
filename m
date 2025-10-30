From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Thu, 30 Oct 2025 08:00:17 +0000
Message-ID: <455551.rc2476753820@nixpkgs.nixlore.dev>
In-Reply-To: <455551.patch.01c95078d95d@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.patch.01c95078d95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2476753820
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +  # checkPhase = lib.optionalString enableTests ''
> +  #   runHook preCheck
> +  #
> +  #   cd feather-tk/src/feather-tk-build
> +  #   ${if stdenv.isLinux then "xvfb-run" else ""} ctest --verbose -C Release
> +  #
> +  #   runHook postCheck
> +  # '';

Why leaving this commented?
