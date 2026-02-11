From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Wed, 11 Feb 2026 23:03:13 +0000
Message-ID: <488386.rc2795974231@nixpkgs.nixlore.dev>
In-Reply-To: <488386.rc2795697409@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.rc2795697409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2795974231
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "microchip-pic-avr-tools";
> +    repo = "pyedbglib";
> +    rev = "9bbeceba942772ef31b9c059b761460a782313e";
> +    sha256 = "sha256-iZB/+JEBy5n1zfajmJmEqRVQ2hPzJD/U85SvmyFiGhc=";
> +  };

Oh, if there are no sdists, then, stay on GitHub and use the commit corresponding to the release.
Also, please open an issue upstream asking them to properly tag releases.
