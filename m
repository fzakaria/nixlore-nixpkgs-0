From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt: 3.3.0 -> 3.3.1
Date: Sun, 24 May 2026 17:08:08 +0000
Message-ID: <523401.rc3295015413@nixpkgs.nixlore.dev>
In-Reply-To: <523401.patch.ac33fd62fdd6@nixpkgs.nixlore.dev>
References: <523401@nixpkgs.nixlore.dev> <523401.patch.ac33fd62fdd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523401#discussion_r3295015413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
> @@ -35,14 +35,14 @@
> [...]
> -  version = "3.3.0";
> +  version = "3.3.1";
>  
>    src = fetchFromGitLab {
>      domain = "salsa.debian.org";
>      owner = "apt-team";
>      repo = "apt";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
nit
