From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 15:30:50 +0000
Message-ID: <481112.rc2702506662@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702480187@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702480187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702506662
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -103,485 +92,36 @@ assert lib.asserts.assertMsg (
> [...]
> -      hash = "sha256-oSRhWWVraitoVDqGlFOVzdCkaNqFGOHLjJu75CSc388=";
> -    })
> -    (fetchpatch {
> -      name = "64_fs_sfs_check_if_allocated_memory_is_NULL.patch";
> -      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=e3c578a56f9294e286b6028ca7c1def997a17b15";
> -      hash = "sha256-7tvFbmjWmWmmRykQjMvZV6IYlhSS8oNR7YfaO5XXAfU=";
> -    })
> +    # This commit messes up the linking stage of kernel.img, doing the complete opposite of its goal.

> Has this been reported upstream? If so, please link.

 grub won't work if we don't do this btw
