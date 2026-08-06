From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 06 Aug 2026 20:48:13 +0000
Message-ID: <481112.rc3731803806@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.5280777ebaaa@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.5280777ebaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3731803806
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/add-hidden-menu-entries.patch b/pkgs/by-name/gr/grub2/add-hidden-menu-entries.patch
> @@ -1,42 +1,86 @@
> [...]
> +diff --git a/grub-core/commands/blsuki.c b/grub-core/commands/blsuki.c
> +index 4133d3111..26055f91f 100644
> +--- a/grub-core/commands/blsuki.c
> ++++ b/grub-core/commands/blsuki.c
> +@@ -1022,7 +1022,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
> + 			linux_cmd, initrd_cmd ? initrd_cmd : "",
> + 			dt_cmd ? dt_cmd : "");
> +

`git diff --check` fails on mixed indentation and trailing whitespace here and in `bootstrap-po-downloads.patch`. Please clean the patch files.
