From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 17:39:48 +0000
Message-ID: <501960.rc2969853527@nixpkgs.nixlore.dev>
In-Reply-To: <501960.patch.0790c02eaffe@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev> <501960.patch.0790c02eaffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960#discussion_r2969853527
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -46,6 +45,10 @@ buildGoModule (finalAttrs: {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  nativeCheckInputs = [
> +    git

```suggestion
    gitMinimal
```
