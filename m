From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 01:07:03 +0000
Message-ID: <481112.rc2701904398@nixpkgs.nixlore.dev>
In-Reply-To: <481112.r3674948558@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.r3674948558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2701904398
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub.nix b/nixos/tests/grub.nix
> @@ -60,4 +60,9 @@
>      with subtest("Machine boots correctly"):
>          machine.wait_for_unit("multi-user.target")
>    '';
> +  /*
> +    As of GRUB 2.14, login error text would be something like `error: normal/auth.c:grub_auth_check_authentication:285:access denied.`
> +
> +    I guess all we need to know if it contains the words `access denied`.
> +  */

I don't think having this here (in this file in general, and far away from the relevant line) is useful.

```suggestion
```
