From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 2.0.11 -> 2.2.3
Date: Sat, 11 Jul 2026 23:16:00 +0000
Message-ID: <529230.rc3565210651@nixpkgs.nixlore.dev>
In-Reply-To: <529230.patch.5fd7b6365b82@nixpkgs.nixlore.dev>
References: <529230@nixpkgs.nixlore.dev> <529230.patch.5fd7b6365b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529230#discussion_r3565210651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    pname = "postsrsd";
> -  version = "2.0.11";
> +  version = "2.2.7";
>  
>    src = fetchFromGitHub {
>      owner = "roehling";
>      repo = "postsrsd";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
