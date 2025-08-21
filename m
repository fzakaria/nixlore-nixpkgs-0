From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop abbradar
Date: Thu, 21 Aug 2025 10:00:02 +0000
Message-ID: <429059.rc2290546353@nixpkgs.nixlore.dev>
In-Reply-To: <429059.patch.978931902c68@nixpkgs.nixlore.dev>
References: <429059@nixpkgs.nixlore.dev> <429059.patch.978931902c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429059#discussion_r2290546353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
> @@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus;
>      mainProgram = "ioquake3";
>      maintainers = with lib.maintainers; [
> -      abbradar
> +      drupol

Rebase went wrong here.
