From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig-checker: 3.5.0 -> 3.6.0
Date: Wed, 26 Nov 2025 07:58:07 +0000
Message-ID: <465177.rc2563810907@nixpkgs.nixlore.dev>
In-Reply-To: <465177.patch.e612ef2f174a@nixpkgs.nixlore.dev>
References: <465177@nixpkgs.nixlore.dev> <465177.patch.e612ef2f174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465177#discussion_r2563810907
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editorconfig-checker/package.nix b/pkgs/by-name/ed/editorconfig-checker/package.nix
> @@ -34,15 +35,15 @@ buildGoModule rec {
>      package = editorconfig-checker;
>    };
>  
> -  meta = with lib; {
> -    changelog = "https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/${src.rev}";
> +  meta = {
> +    changelog = "https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/editorconfig-checker/editorconfig-checker/releases/tag/${finalAttrs.src.tag}";
```
