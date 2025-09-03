From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-macros-plugin: 1.0.5 -> 1.3.9
Date: Wed, 03 Sep 2025 02:31:22 +0000
Message-ID: <439723.rc2317604460@nixpkgs.nixlore.dev>
In-Reply-To: <439723.patch.fa79411c9479@nixpkgs.nixlore.dev>
References: <439723@nixpkgs.nixlore.dev> <439723.patch.fa79411c9479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439723#discussion_r2317604460
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-test/default.nix b/pkgs/development/python-modules/mkdocs-test/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mkdocs_test"
> +  ];
> +
> +  meta = {
> +    description = "A framework for testing MkDocs projects";

```suggestion
    description = "Framework for testing MkDocs projects";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
