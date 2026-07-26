From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli2: modernize
Date: Sun, 26 Jul 2026 22:57:54 +0000
Message-ID: <546104.rc3653630662@nixpkgs.nixlore.dev>
In-Reply-To: <546104.patch.7c57a24f23a5@nixpkgs.nixlore.dev>
References: <546104@nixpkgs.nixlore.dev> <546104.patch.7c57a24f23a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546104#discussion_r3653630662
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownlint-cli2/package.nix b/pkgs/by-name/ma/markdownlint-cli2/package.nix
> @@ -39,7 +38,7 @@ buildNpmPackage rec {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
