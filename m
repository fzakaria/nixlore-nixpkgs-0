From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine module: Remove `graphics: yes` from config; already defaulted upstream
Date: Sat, 24 Oct 2026 14:14:04 +0000
Message-ID: <459335.rc4367381613@nixpkgs.nixlore.dev>
In-Reply-To: <459335.rc3425694989@nixpkgs.nixlore.dev>
References: <459335@nixpkgs.nixlore.dev> <459335.rc3425694989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459335#discussion_r4367381613
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -460,7 +460,6 @@ def install_bootloader() -> None:
>          timeout: {timeout}
>          editor_enabled: {editor_enabled}
>          hash_mismatch_panic: {hash_mismatch_panic}
> -        graphics: yes

https://github.com/NixOS/nixpkgs/pull/578331
