From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyhanko: 0.25.3 -> 0.31.0
Date: Sun, 09 Nov 2025 03:29:14 +0000
Message-ID: <459577.rc2507582444@nixpkgs.nixlore.dev>
In-Reply-To: <459577.patch.1833e4b2091c@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev> <459577.patch.1833e4b2091c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577#discussion_r2507582444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      "--version-regex=pyhanko-certvalidator/v(\\d+.\\d+.\\d+)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Sign and stamp PDF files";
> +    mainProgram = "pyhanko";
> +    changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/pyhanko-cli/v${version}/docs/changelog.rst#pyhanko-cli";

```suggestion
    changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/${src.tag}/docs/changelog.rst#pyhanko-cli";
```
