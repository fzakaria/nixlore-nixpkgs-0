From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.34 -> 4.38M3
Date: Sun, 16 Nov 2025 15:47:02 +0000
Message-ID: <462225.rc2532041227@nixpkgs.nixlore.dev>
In-Reply-To: <462225.rc2531981423@nixpkgs.nixlore.dev>
References: <462225@nixpkgs.nixlore.dev> <462225.rc2531981423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462225#discussion_r2532041227
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -9,29 +9,29 @@
>    stripJavaArchivesHook,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

Read the comment below.
