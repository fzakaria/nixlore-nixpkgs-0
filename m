From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocities-deploy: init at 0.1.21
Date: Sat, 06 Jun 2026 01:39:46 +0000
Message-ID: <468347.rc3366268346@nixpkgs.nixlore.dev>
In-Reply-To: <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
References: <468347@nixpkgs.nixlore.dev> <468347.patch.66f668b418ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468347#discussion_r3366268346
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-deploy/package.nix b/pkgs/by-name/ne/neocities-deploy/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kugland";
> +    repo = "neocities-deploy";
> +    rev = "v${version}";
> +    hash = "sha256-ZOiHFK3CrDvCNoH5LoB7EUmjF9M6syYvqthpWm9uoCE=";
> +  };
> +  cargoHash = "sha256-CpUC+u+3+2EdnCpOfm+sYIiVY/ftfcHZ6zH6jqdF9P8=";
> +  doCheck = false; # This package's tests are impure

given you are not only the maintainer but the author of the package, you're in a decent position to resolve this, are you not?
