From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Wed, 10 Jun 2026 00:44:03 +0000
Message-ID: <521761.rc3384732132@nixpkgs.nixlore.dev>
In-Reply-To: <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3384732132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -106,7 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        lambda-11235
>        Gliczy
> +      philocalyst
>      ];
>      platforms = lib.platforms.all;
> +    changelog = "https://github.com/taisei-project/taisei/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/taisei-project/taisei/releases/tag/${finalAttrs.src.tag}";
```
