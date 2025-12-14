From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Sun, 14 Dec 2025 17:07:48 +0000
Message-ID: <470255.rc2617330296@nixpkgs.nixlore.dev>
In-Reply-To: <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev> <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#discussion_r2617330296
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "joaotavora";
> +    repo = "rassumfrassum";
> +    rev = "v${version}";
> +    hash = "sha256-fZr1GqvsGmvCnm2CnOiLj7Yyqs1HL4nxbQMDNWxKPT0=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];
> +

could you add a pythonImportsCheck? https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#python-library-packages-in-nixpkgs-python-library-packages-in-nixpkgs

Also, could you figure out some sort of way to run the tests in `test/`? Maybe try `pytestCheckHook`? see link above
