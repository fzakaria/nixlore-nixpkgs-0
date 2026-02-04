From: "NeuerUser" <NeuerUser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd: package is 3 years old, please update to current stable 1.94.9
Date: Wed, 04 Feb 2026 21:14:19 +0000
Message-ID: <486951.c3849777417@nixpkgs.nixlore.dev>
In-Reply-To: <486951@nixpkgs.nixlore.dev>
References: <486951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486951#issuecomment-3849777417
X-GitHub-Login: NeuerUser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where are you pulling this version from as `1.94.5` is the latest in [their GitLab](https://gitlab.freedesktop.org/libfprint/fprintd/-/tags)? [Llibfprint](https://gitlab.freedesktop.org/libfprint/libfprint/-/releases) and fprintd are not the same.
> 
> Libfprint is on the latest version in `25.11`.
> 
> [nixpkgs/pkgs/by-name/li/libfprint/package.nix](https://github.com/NixOS/nixpkgs/blob/e576e3c9cf9bad747afcddd9e34f51d18c855b4e/pkgs/by-name/li/libfprint/package.nix#L22-L27)
> 
> Lines 22 to 27 in [e576e3c](/NixOS/nixpkgs/commit/e576e3c9cf9bad747afcddd9e34f51d18c855b4e)
>  stdenv.mkDerivation (finalAttrs: { 
>    pname = "libfprint"; 
>    version = "1.94.9"; 
>    outputs = [ 
>      "out" 
>      "devdoc"

Yes, indeed!!! I looked up fprintd on search.nixos.org, but it is libfprint. I removed my own compilation and the version in nixpkgs installs as 1.94.9. So, it has already been updated.

Sorry for the confusion.
