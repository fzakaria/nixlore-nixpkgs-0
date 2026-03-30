From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Mon, 30 Mar 2026 03:16:12 +0000
Message-ID: <504804.rc3007307693@nixpkgs.nixlore.dev>
In-Reply-To: <504804.patch.3aac71b41df0@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.patch.3aac71b41df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3007307693
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subtitle-parser/default.nix b/pkgs/development/python-modules/subtitle-parser/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "tests.py"
> +  ];
> +
> +  pythonImportsCheck = [ "subtitle_parser" ];
> +
> +  meta = {
> +    homepage = "https://github.com/remram44/subtitle-parser";
> +    changelog = "https://raw.githubusercontent.com/remram44/subtitle-parser/refs/tags/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://raw.githubusercontent.com/remram44/subtitle-parser/refs/tags/${finalAttrs.src.tag}/CHANGELOG.md";
```
