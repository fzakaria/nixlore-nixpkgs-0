From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Tue, 24 Mar 2026 12:33:00 +0000
Message-ID: <454333.rc2981229943@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc2970004270@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc2970004270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r2981229943
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
> @@ -6,7 +6,7 @@
>    updateAutotoolsGnuConfigScriptsHook,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

done, was just a leftover from previous implementation or merge conflict
