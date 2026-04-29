From: "mescande" <mescande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patch-ng: 1.18.1 -> 1.19.0
Date: Wed, 29 Apr 2026 07:55:59 +0000
Message-ID: <450014.rc3159396100@nixpkgs.nixlore.dev>
In-Reply-To: <450014.patch.88fbb8598a10@nixpkgs.nixlore.dev>
References: <450014@nixpkgs.nixlore.dev> <450014.patch.88fbb8598a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450014#discussion_r3159396100
X-GitHub-Login: mescande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patch-ng/default.nix b/pkgs/development/python-modules/patch-ng/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.19.0"; # note: `conan` package may require a hardcoded one
>    format = "setuptools";
>    pname = "patch-ng";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-Uv1G7kb2yGZ2kmgsH9cTTtxlotLQhOvsHSlaYIf8ApE=";
> +    sha256 = "sha256-J0hHkvSsHBX+Lz5M7PdLuYM9M7dccVtx0Zn34efR94Y=";

```suggestion
    sha256 = "sha256-X/OujL/zEZ5KkijFY6vgfUs/L1pslIfAl6TcAaTjA6U=";
```
