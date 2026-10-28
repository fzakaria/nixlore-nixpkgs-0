From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowbar-cli: init at 0.1.5
Date: Wed, 28 Oct 2026 03:03:55 +0000
Message-ID: <579696.rc4396481406@nixpkgs.nixlore.dev>
In-Reply-To: <579696.patch.6c684b98b5df@nixpkgs.nixlore.dev>
References: <579696@nixpkgs.nixlore.dev> <579696.patch.6c684b98b5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579696#discussion_r4396481406
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowbar-cli/package.nix b/pkgs/by-name/cr/crowbar-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ python3Packages.hatchling ];
> +
> +  # standard library only
> +  dependencies = [ ];
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    python -m unittest tests.test_unit

unitTestCheckHook can probably just be used
