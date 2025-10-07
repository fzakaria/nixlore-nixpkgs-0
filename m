From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Tue, 07 Oct 2025 03:56:23 +0000
Message-ID: <449342.rc2409273116@nixpkgs.nixlore.dev>
In-Reply-To: <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev> <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#discussion_r2409273116
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cruise";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/NucleoFusion/cruise/releases/download/v${version}/cruise_Linux_x86_64.tar.gz";
> +    hash = "sha256-L7FLDKVQ0ntGs1rLPdbDlzIDB9KE/1nFNwPRvs6aHIY=";
> +  };

if possible, we typically prefer to use fetchFromGitHub and build from source
