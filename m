From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civicrm: init at 6.7.0
Date: Sat, 04 Oct 2025 21:09:12 +0000
Message-ID: <448618.rc2404169699@nixpkgs.nixlore.dev>
In-Reply-To: <448618.patch.c428c820854b@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev> <448618.patch.c428c820854b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618#discussion_r2404169699
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cv/package.nix b/pkgs/by-name/cv/cv/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  phar = stdenv.mkDerivation rec {
> +    name = "cv";
> +    version = "0.3.65";
> +    src = fetchurl {
> +      url = "https://download.civicrm.org/cv/cv-${version}.phar";
> +      hash = "sha256-4ILEWqx6PDvPM07DdFetBrRwqlOs3kIHNibc8jc78OE=";
> +    };
> +    phases = [ "installPhase" ];

setting `phases` is deprecated:
- github.com/NixOS/nixpkgs/issues/28910
