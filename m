From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 03 Sep 2025 02:33:41 +0000
Message-ID: <439723.rc2317607006@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.5fcf09051edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2317607006
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix b/pkgs/development/python-modules/mkdocs-macros-plugin/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "test_pages"
> +    "test_strict"
> +  ];
> +
> +  meta = {
> +    description = "Create richer and more beautiful pages in MkDocs, by using variables and calls to macros in the markdown code";
> +    homepage = "https://github.com/fralau/mkdocs-macros-plugin";
> +    changelog = "https://github.com/fralau/mkdocs-macros-plugin/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/fralau/mkdocs-macros-plugin/blob/${src.tag}/CHANGELOG.md";
```
