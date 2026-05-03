From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] various: fix `meta.changelog` in orphaned packages, batch 3
Date: Sun, 03 May 2026 19:05:45 +0000
Message-ID: <516195.rc3178613427@nixpkgs.nixlore.dev>
In-Reply-To: <516195.patch.3b0aa6ae504a@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev> <516195.patch.3b0aa6ae504a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195#discussion_r3178613427
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cssselect/default.nix b/pkgs/development/python-modules/cssselect/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "CSS Selectors for Python";
>      homepage = "https://cssselect.readthedocs.io/";
> -    changelog = "https://github.com/scrapy/cssselect/v${version}//CHANGES";
> +    changelog = "https://github.com/scrapy/cssselect/blob/${version}/CHANGES";

```suggestion
    changelog = "https://github.com/scrapy/cssselect/blob/v${version}/CHANGES";
```
