From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncalled-for: init at 0.3.1
Date: Mon, 13 Apr 2026 18:45:49 +0000
Message-ID: <509506.rc3075095227@nixpkgs.nixlore.dev>
In-Reply-To: <509506.patch.78066a571300@nixpkgs.nixlore.dev>
References: <509506@nixpkgs.nixlore.dev> <509506.patch.78066a571300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509506#discussion_r3075095227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uncalled-for/default.nix b/pkgs/development/python-modules/uncalled-for/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pytest-cov-stub
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Async dependency injection for Python functions";
> +    homepage = "https://github.com/chrisguidry/uncalled-for";

```suggestion
    homepage = "https://github.com/chrisguidry/uncalled-for";
    changelog = "https://github.com/chrisguidry/uncalled-for/releases/tag/${finalAttrs.src.tag}";
```
