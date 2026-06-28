From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 28 Jun 2026 16:01:09 +0000
Message-ID: <524127.rc3488149146@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3488149146
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +109,60 @@ in
>            Ensures the named printer is the default CUPS printer / printer queue.
>          '';
>        };
> +      ensureClasses = mkOption {
> +        description = ''
> +          Will ensure that the given CUPS classes are configured as declared. Please note that it is

Nit: 80 characters per line would make the diff easier to read without scrolling or reading broken lines.
