From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: move NIX_LDFLAGS into env for structuredAttrs
Date: Mon, 02 Feb 2026 07:24:04 +0000
Message-ID: <486100.rc2752928033@nixpkgs.nixlore.dev>
In-Reply-To: <486100.patch.31baa9d9b177@nixpkgs.nixlore.dev>
References: <486100@nixpkgs.nixlore.dev> <486100.patch.31baa9d9b177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486100#discussion_r2752928033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -172,10 +172,14 @@ stdenv.mkDerivation (finalAttrs: {
>    enableParallelBuilding = true;
>  
>    # Fix linker error on Darwin (see https://trac.macports.org/ticket/61865)

The comment should be moved too downwards too 🙏 .
