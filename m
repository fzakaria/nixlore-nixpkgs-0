From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Tue, 14 Apr 2026 07:14:33 +0000
Message-ID: <509495.rc3077720590@nixpkgs.nixlore.dev>
In-Reply-To: <509495.patch.0c3df06508aa@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev> <509495.patch.0c3df06508aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#discussion_r3077720590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fli/default.nix b/pkgs/development/python-modules/fli/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  patches = [
> +    # Fix regression in shell completion generation.
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/punitarani/fli/pull/130.patch";
> +      hash = "sha256-8NNRg/COpm0VURwKQZU87trarrfBgX21+TXexKdPLzM=";
> +    })
> +  ];

This should go right after `src`
