From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Fri, 08 Aug 2025 08:17:35 +0000
Message-ID: <429106.rc2262261722@nixpkgs.nixlore.dev>
In-Reply-To: <429106.patch.a997ac0dc22d@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev> <429106.patch.a997ac0dc22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106#discussion_r2262261722
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
> @@ -47,13 +53,13 @@ assert enablePython -> pythonPackages != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "SIRIUS";
> -  version = "7.6.2";
> +  version = "unstable-2025-07-23";

```suggestion
  version = "7.8.0-unstable-2025-07-23";
```
