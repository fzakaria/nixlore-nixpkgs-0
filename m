From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier{,-unwrapped}: split into unwrapped package and wrapper
Date: Tue, 25 Aug 2026 10:24:19 +0000
Message-ID: <556296.rc3852034791@nixpkgs.nixlore.dev>
In-Reply-To: <556296.patch.97307a156365@nixpkgs.nixlore.dev>
References: <556296@nixpkgs.nixlore.dev> <556296.patch.97307a156365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556296#discussion_r3852034791
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-unwrapped/package.nix b/pkgs/by-name/pr/prettier-unwrapped/package.nix
> @@ -145,8 +145,9 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      mainProgram = "prettier";
>      maintainers = with lib.maintainers; [
> -      l0b0
>        S0AndS0
> +      l0b0

This line move looks accidental.
