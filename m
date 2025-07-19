From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.noaa-coops: init at 0.4.0
Date: Sat, 19 Jul 2025 18:45:43 +0000
Message-ID: <426563.rc2217413020@nixpkgs.nixlore.dev>
In-Reply-To: <426563.rc2217309747@nixpkgs.nixlore.dev>
References: <426563@nixpkgs.nixlore.dev> <426563.rc2217309747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426563#discussion_r2217413020
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/noaa-coops/default.nix b/pkgs/development/python-modules/noaa-coops/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dependencies = [
> +    pandas
> +    requests
> +    zeep
> +  ];
> +
> +  # The package does not include tests in the PyPI source distribution
> +  doCheck = false;

Created https://github.com/GClunies/noaa_coops/issues/68

Can we merge this as-is, and I can update the package if or when the git source is tagged?
