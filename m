From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: move NIX_LDFLAGS into env for structuredAttrs
Date: Mon, 02 Feb 2026 11:11:29 +0000
Message-ID: <486100.rc2753814899@nixpkgs.nixlore.dev>
In-Reply-To: <486100.rc2752928033@nixpkgs.nixlore.dev>
References: <486100@nixpkgs.nixlore.dev> <486100.rc2752928033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486100#discussion_r2753814899
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -172,10 +172,14 @@ stdenv.mkDerivation (finalAttrs: {
>    enableParallelBuilding = true;
>  
>    # Fix linker error on Darwin (see https://trac.macports.org/ticket/61865)

Thanks for the review - fixed!
