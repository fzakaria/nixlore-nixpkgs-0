From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 23 Jun 2026 10:48:49 +0000
Message-ID: <524127.rc3459070506@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3436354728@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3436354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3459070506
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +123,61 @@ in
> [...]
> +        description = ''
> +          Will regularly ensure that the given CUPS classes are configured as declared. Any manual
> +          overrides to the classes declared here will be overridden eventually. This configuration
> +          will not delete any classes that have been removed from the list. I order to list classes
> +          you can use {command}`lpstat -c`. It will list any classes without members as having a
> +          member titled `unknown`. Print jobs to empty classes will silently fail. In order to
> +          remove a class, run {command}`lpadmin -x <class name>`. Classes can still be added
> +          manually. For more on classes see <https://www.cups.org/doc/admin.html#CLASSES>, or

Thanks for the thorough replies! By the way, once the PR is ready for re-review you can click the :recycle:-like icon next to the reviewer to request a new review.
