From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: don't read all of /nix/store during installation
Date: Sun, 02 Aug 2026 12:18:26 +0000
Message-ID: <548388.rc3698978309@nixpkgs.nixlore.dev>
In-Reply-To: <548388.rc3698784869@nixpkgs.nixlore.dev>
References: <548388@nixpkgs.nixlore.dev> <548388.rc3698784869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548388#discussion_r3698978309
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -1,4 +1,4 @@
> -#!@python3@/bin/python3 -B
> +#!@python3@/bin/python3 -BP

Sure.
