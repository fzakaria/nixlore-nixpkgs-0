From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bnnumerizer: migrate to pyproject
Date: Wed, 17 Jun 2026 22:49:41 +0000
Message-ID: <528825.rc3431920603@nixpkgs.nixlore.dev>
In-Reply-To: <528825.patch.93e6226740d8@nixpkgs.nixlore.dev>
References: <528825@nixpkgs.nixlore.dev> <528825.patch.93e6226740d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528825#discussion_r3431920603
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bnnumerizer/default.nix b/pkgs/development/python-modules/bnnumerizer/default.nix
> @@ -2,18 +2,23 @@
> [...]
>      hash = "sha256-Qd9v0Le1GqTsR3a2ZDzt6+5f0R4zXX1W1KIMCFFeXw0=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    pythonImportsCheck = [ "bnnumerizer" ];
>  
>    # https://github.com/mnansary/bnUnicodeNormalizer/issues/10

This issue was closed, can you look into it?
