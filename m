From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 02:54:54 +0000
Message-ID: <481112.rc2702033867@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702033867
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,485 +91,38 @@ assert lib.asserts.assertMsg (
> [...]
> +  src = fetchurl {
> +    url = "mirror://gnu/grub/grub-${version}.tar.xz";
> +    hash = "sha256-vI08c1NbiDjYyOJlTXPtxOaujIrNtF1d9dyaFUdEbUM=";
>    };
> 
>    patches = [
>      ./fix-bash-completion.patch
> -    ./add-hidden-menu-entries.patch

The origin, which got lost when the patch got vendored. Both links still work.

 - https://lists.gnu.org/archive/html/grub-devel/2016-04/msg00089.html
 - https://marc.info/?l=grub-devel&m=146193404929072&w=2

The patch is part of openSUSE's GRUB.

 - https://build.opensuse.org/projects/openSUSE:Factory/packages/grub2/files/grub2-Add-hidden-menu-entries.patch?expand=1

The git view:

 - https://src.opensuse.org/pool/grub2/src/commit/7d75dafed231d96f0e3479256e75a79941eac3a81f0abdb65453b5c4dd12d5e3/grub2-Add-hidden-menu-entries.patch

They're still shipping 2.12. But given that version 2.14 just recently got released, it's not too surprising it's not yet updated out there.
