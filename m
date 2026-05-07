From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20251225 -> 20260426; add nix-update-script
Date: Thu, 07 May 2026 22:35:13 +0000
Message-ID: <514469.rc3205079392@nixpkgs.nixlore.dev>
In-Reply-To: <514469.patch.c2a6fda55675@nixpkgs.nixlore.dev>
References: <514469@nixpkgs.nixlore.dev> <514469.patch.c2a6fda55675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514469#discussion_r3205079392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -5,17 +5,18 @@
> [...]
>    pname = "nawk";
> -  version = "20251225";
> +  version = "20260426";
>  
>    src = fetchFromGitHub {
>      owner = "onetrueawk";
>      repo = "awk";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
nit
