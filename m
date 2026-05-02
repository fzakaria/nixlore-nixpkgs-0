From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.zha: 1.1.2 -> 1.3.0
Date: Sat, 02 May 2026 00:40:18 +0000
Message-ID: <515610.rc3175713740@nixpkgs.nixlore.dev>
In-Reply-To: <515610@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610#discussion_r3175713740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation {
>    makeFlags = [
>      # The PREFIX var is hardcoded in the makefile.
>      "PREFIX=$(out)"
> +    # Disables the incompatible-pointer-types build check.
> +    "CFLAGS=-Wno-error=incompatible-pointer-types"

Can we use `hardeningDisable`?
