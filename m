From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Thu, 11 Jun 2026 03:36:19 +0000
Message-ID: <524479.rc3393087360@nixpkgs.nixlore.dev>
In-Reply-To: <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
References: <524479@nixpkgs.nixlore.dev> <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479#discussion_r3393087360
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -20,15 +20,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "intel";
> -    repo = "linux-sgx";
> +    repo = "confidential-computing.sgx";
>      rev = "sgx_${versionTag}";
> -    hash = "sha256-hNmh4IgNJDNqt2xF8zBnD/x+saMyMk5hZLA3aOqzqEA=";
> +    hash = "sha256-zNSL03Mx3VaTXh/VIDlhHnaWmnooKkPxWHoYMhf6WcU=";

Source hash isn't matching for me

```
error: hash mismatch in fixed-output derivation '/nix/store/0jcyvf0h3119l2nsy5azw8bv7g178f45-source.drv':
         specified: sha256-zNSL03Mx3VaTXh/VIDlhHnaWmnooKkPxWHoYMhf6WcU=
            got:    sha256-gi4aNXHMHuPmc36JalALAXjIdn4COuXOZzC6dQRB6nU=
```
