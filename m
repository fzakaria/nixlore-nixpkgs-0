From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 31 May 2026 20:27:34 +0000
Message-ID: <447173.rc3330883724@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3329684052@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3329684052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3330883724
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -421,12 +607,80 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +                f"{boot_file.system_identifier.generation}, an older generation",
> +                file=sys.stderr,
> +            )
> +            print(
> +                "note: this is normal after having removed "
> +                "or renamed a file in `boot.initrd.secrets`",
> +                file=sys.stderr,
> +            )

Done!
