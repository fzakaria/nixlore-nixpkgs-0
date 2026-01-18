From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 14:53:06 +0000
Message-ID: <481112.rc2702480552@nixpkgs.nixlore.dev>
In-Reply-To: <481112.r3675529780@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.r3675529780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702480552
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -103,485 +92,36 @@ assert lib.asserts.assertMsg (
> [...]
> -    (fetchpatch {
> -      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_1_2.patch";
> -      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=ac1512b872af8567b408518a7efa01607a0219ae";
> -      hash = "sha256-deyp6Yatlgv86bYMt7WcWhKg8J6StDPUEy4UPHqJYIc=";
> +      name = "00_fix_linking.patch";
> +      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=ac042f3f58d33ce9cd5ff61750f06da1a1d7b0eb";
> +      revert = true;
> +      hash = "sha256-uYlS4r0frL62H35Bts+W9l4MOHCcoBGOhbCQtxU363s=";

Patch does not seem obviously related to its name and has no explanation.
