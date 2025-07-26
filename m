From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucobol: Add missing enclosing end verbatim to texi docs
Date: Sat, 26 Jul 2025 09:44:43 +0000
Message-ID: <428408.rc2232827200@nixpkgs.nixlore.dev>
In-Reply-To: <428408.patch.689fddd8abde@nixpkgs.nixlore.dev>
References: <428408@nixpkgs.nixlore.dev> <428408.patch.689fddd8abde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428408#discussion_r2232827200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./fix-libxml2-include.patch
> +    ./fix-verbatim.patch

Is this issue reported upstream ? If that's the case, then it is better to use `fetchpatch` and retrieve the patch from upstream.
