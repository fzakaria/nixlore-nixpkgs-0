From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tea: 0.14.0 -> 0.15.1
Date: Sat, 22 Aug 2026 18:04:59 +0000
Message-ID: <554629.rc3836668716@nixpkgs.nixlore.dev>
In-Reply-To: <554629.patch.c1d3bb8663c6@nixpkgs.nixlore.dev>
References: <554629@nixpkgs.nixlore.dev> <554629.patch.c1d3bb8663c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554629#discussion_r3836668716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
> @@ -36,7 +37,10 @@ buildGoModule (finalAttrs: {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +  nativeCheckInputs = [
> +    git

```suggestion
    gitMinimal
```
