From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatop: 3.1 -> 3.2.2 and fix build
Date: Fri, 07 Nov 2025 17:42:52 +0000
Message-ID: <459364.rc2504767973@nixpkgs.nixlore.dev>
In-Reply-To: <459364.patch.a10d60826423@nixpkgs.nixlore.dev>
References: <459364@nixpkgs.nixlore.dev> <459364.patch.a10d60826423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459364#discussion_r2504767973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/netatop/default.nix b/pkgs/os-specific/linux/netatop/default.nix
> @@ -2,22 +2,23 @@
> [...]
>  
>  let
> -  version = "3.1";
> +  version = "3.2.2";
>  in
>  
>  stdenv.mkDerivation {
>    name = "netatop-${kernel.version}-${version}";

```suggestion
  pname = "netatop";
  inherit version;
  name = "netatop-${kernel.version}-${version}";
```
