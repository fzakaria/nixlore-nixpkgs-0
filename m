From: "mescande" <mescande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patch-ng: 1.18.1 -> 1.19.0
Date: Tue, 28 Apr 2026 15:35:52 +0000
Message-ID: <450014.rc3155357507@nixpkgs.nixlore.dev>
In-Reply-To: <450014.patch.88fbb8598a10@nixpkgs.nixlore.dev>
References: <450014@nixpkgs.nixlore.dev> <450014.patch.88fbb8598a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450014#discussion_r3155357507
X-GitHub-Login: mescande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patch-ng/default.nix b/pkgs/development/python-modules/patch-ng/default.nix
> @@ -5,13 +5,13 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "1.18.1"; # note: `conan` package may require a hardcoded one
> +  version = "1.19.0"; # note: `conan` package may require a hardcoded one

1.19.1 is out, maybe skip a version here ?

```suggestion
  version = "1.19.1"; # note: `conan` package may require a hardcoded one
```
