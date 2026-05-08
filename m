From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo_0_10: 0.10.5 -> 0.10.6
Date: Fri, 08 May 2026 00:03:36 +0000
Message-ID: <517642.rc3205351930@nixpkgs.nixlore.dev>
In-Reply-To: <517642.patch.50c473dad97d@nixpkgs.nixlore.dev>
References: <517642@nixpkgs.nixlore.dev> <517642.patch.50c473dad97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517642#discussion_r3205351930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podofo_0_10/package.nix b/pkgs/by-name/po/podofo_0_10/package.nix
> @@ -17,13 +17,13 @@
> [...]
>    pname = "podofo";
> -  version = "0.10.5";
> +  version = "0.10.6";
>  
>    src = fetchFromGitHub {
>      owner = "podofo";
>      repo = "podofo";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
nit
