From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine module: Remove `graphics: yes` from config; already defaulted upstream
Date: Wed, 17 Jun 2026 07:43:03 +0000
Message-ID: <459335.rc3426425331@nixpkgs.nixlore.dev>
In-Reply-To: <459335.rc3425694989@nixpkgs.nixlore.dev>
References: <459335@nixpkgs.nixlore.dev> <459335.rc3425694989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459335#discussion_r3426425331
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -460,7 +460,6 @@ def install_bootloader() -> None:
>          timeout: {timeout}
>          editor_enabled: {editor_enabled}
>          hash_mismatch_panic: {hash_mismatch_panic}
> -        graphics: yes

Yes, I believe that would be appropriate.
Some BIOS users might want to set it to false to retain text mode.
