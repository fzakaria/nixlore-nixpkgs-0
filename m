From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove unused arguments, use finalAttrs
Date: Mon, 11 May 2026 13:13:24 +0000
Message-ID: <518844.rc3219156485@nixpkgs.nixlore.dev>
In-Reply-To: <518844.patch.eb59c2553d68@nixpkgs.nixlore.dev>
References: <518844@nixpkgs.nixlore.dev> <518844.patch.eb59c2553d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518844#discussion_r3219156485
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
> @@ -35,7 +35,7 @@ buildNpmPackage rec {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/eslint/eslint/blob/${src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/eslint/eslint/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/eslint/eslint/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
