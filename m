From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uasiren: migrate to pyproject
Date: Thu, 13 Aug 2026 16:02:05 +0000
Message-ID: <552311.rc3776978911@nixpkgs.nixlore.dev>
In-Reply-To: <552311.patch.f682376dcfee@nixpkgs.nixlore.dev>
References: <552311@nixpkgs.nixlore.dev> <552311.patch.f682376dcfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552311#discussion_r3776978911
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uasiren/default.nix b/pkgs/development/python-modules/uasiren/default.nix
> @@ -45,10 +47,10 @@ buildPythonPackage {
>    ];
>  
>    meta = {
> -    changelog = "https://github.com/PaulAnnekov/uasiren/releases/tag/v${version}";
> +    changelog = "https://github.com/PaulAnnekov/uasiren/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/PaulAnnekov/uasiren/releases/tag/${finalAttrs.src.tag}";
```
