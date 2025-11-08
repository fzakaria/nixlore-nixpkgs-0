From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-glightbox 0.4.0 -> 0.5.2
Date: Sat, 08 Nov 2025 04:01:53 +0000
Message-ID: <457858.rc2506146618@nixpkgs.nixlore.dev>
In-Reply-To: <457858.patch.1cd75316d958@nixpkgs.nixlore.dev>
References: <457858@nixpkgs.nixlore.dev> <457858.patch.1cd75316d958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457858#discussion_r2506146618
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [
> +    "selectolax"
> +  ];
> +
> +  meta = {
> +    description = "Python binding to Modest and Lexbor engines. Fast HTML5 parser with CSS selectors for Python";
> +    homepage = "https://github.com/rushter/selectolax";
> +    changelog = "https://github.com/rushter/selectolax/blob/${src.rev}/CHANGES.md";

```suggestion
    changelog = "https://github.com/rushter/selectolax/blob/${src.tag}/CHANGES.md";
```
