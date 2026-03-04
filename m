From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: 1.3.7 -> 1.3.8
Date: Wed, 04 Mar 2026 21:49:57 +0000
Message-ID: <491622.rc2886315289@nixpkgs.nixlore.dev>
In-Reply-To: <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
References: <491622@nixpkgs.nixlore.dev> <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491622#discussion_r2886315289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
> @@ -16,13 +16,13 @@
> [...]
>    pname = "ClassiCube";
> -  version = "1.3.7";
> +  version = "1.3.8";
>  
>    src = fetchFromGitHub {
>      owner = "UnknownShadow200";
>      repo = "ClassiCube";
>      rev = version;

```suggestion
    tag = finalAttrs.version;
```
