From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 20:53:00 +0000
Message-ID: <524127.rc3438827941@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436333699@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436333699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3438827941
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +123,61 @@ in
>            Ensures the named printer is the default CUPS printer / printer queue.
>          '';
>        };
> +      ensureClasses = lib.mkOption {
> +        description = ''
> +          Will regularly ensure that the given CUPS classes are configured as declared. Any manual
> +          overrides to the classes declared here will be overridden eventually. This configuration

>not sure this note is even needed

It would be reasonable to think that this
would be an immutable configuration file if one did not know a lot
about CUPS.
