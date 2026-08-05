From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck: 6.0.1 -> 6.1.0
Date: Wed, 05 Aug 2026 08:53:07 +0000
Message-ID: <549076.rc3719243242@nixpkgs.nixlore.dev>
In-Reply-To: <549076.patch.e2db1a7ce0cf@nixpkgs.nixlore.dev>
References: <549076@nixpkgs.nixlore.dev> <549076.patch.e2db1a7ce0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549076#discussion_r3719243242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
> @@ -12,11 +12,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "rundeck";
> -  version = "6.0.1-20260715";
> +  version = "6.1.0-20260803";

```suggestion
  version = "6.1.0-20260803";
  
  __structuredAttrs = true;
  strictDeps = true;
```
