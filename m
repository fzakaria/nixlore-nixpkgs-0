From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 04 Aug 2026 19:15:54 +0000
Message-ID: <549179.rc3715482113@nixpkgs.nixlore.dev>
In-Reply-To: <549179.rc3715423608@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev> <549179.rc3715423608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#discussion_r3715482113
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr2/package.nix b/pkgs/by-name/ep/epson-escpr2/package.nix
> @@ -27,10 +27,8 @@ stdenv.mkDerivation {
>    patches = [
>      # Fixes "implicit declaration of function" errors
>      # source of patch: https://aur.archlinux.org/packages/epson-inkjet-printer-escpr2
> -    (fetchurl {
> -      url = "https://aur.archlinux.org/cgit/aur.git/plain/bug_x86_64.patch?h=epson-inkjet-printer-escpr2&id=8fbca325d6d39fa3ffe001f90a432380bdeacc2f";

The idea was that we want to avoid accidentally pulling in malicious software on for example r-ryantm PRs. I guess it's unlikely to happen with patches.
