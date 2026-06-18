From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 16:12:12 +0000
Message-ID: <524127.rc3437318013@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436368583@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436368583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3437318013
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +123,61 @@ in
> [...]
> +          will not delete any classes that have been removed from the list. I order to list classes
> +          you can use {command}`lpstat -c`. It will list any classes without members as having a
> +          member titled `unknown`. Print jobs to empty classes will silently fail. In order to
> +          remove a class, run {command}`lpadmin -x <class name>`. Classes can still be added
> +          manually. For more on classes see <https://www.cups.org/doc/admin.html#CLASSES>, or
> +          {command}`man lpadmin`.
> +        '';
> +        type = lib.types.attrsOf (

Fixed.
