From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 16 Jul 2026 14:24:25 +0000
Message-ID: <481112.rc3596282929@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3596282929
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,498 +111,85 @@ assert lib.asserts.assertMsg (
> [...]
> +        hash = "sha256-nFOoIyJqORY3I/mFGB9rcdpsnUcoUwfsQ7F+TQr4Aps=";
> +      })
> +
> +      /*
> +        The commit that we're reverting below breaks the `kernel.img` payload that's generated at runtime.
> +
> +        If we don't do this, we can't install GRUB.
> +      */

Do you have any more information on this, e.g. links to the GRUB bug tracker where this issue is tracked, or is it NixOS specific?
