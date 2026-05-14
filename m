From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Thu, 14 May 2026 16:54:22 +0000
Message-ID: <517800.rc3242928125@nixpkgs.nixlore.dev>
In-Reply-To: <517800.rc3238129072@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.rc3238129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3242928125
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -339,15 +329,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      [
> -        agpl3Only
> -
> -        # Various npm packages
> -        free
> -      ]
> -      ++ lib.optional withAppleEmojis unfree;
> +    license = with lib.licenses; [

26.05 is coming out in like 2 weeks but alright
