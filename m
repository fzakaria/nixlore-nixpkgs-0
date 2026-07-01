From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add NekoBox
Date: Wed, 01 Jul 2026 12:58:22 +0000
Message-ID: <505890.rc3506073302@nixpkgs.nixlore.dev>
In-Reply-To: <505890.patch.d044c6ae26a3@nixpkgs.nixlore.dev>
References: <505890@nixpkgs.nixlore.dev> <505890.patch.d044c6ae26a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505890#discussion_r3506073302
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekobox/package.nix b/pkgs/by-name/ne/nekobox/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +, libtool ? import <nixpkgs> {}.libtool
> +, lib ? import <nixpkgs> {}.lib
> +, bash ? import <nixpkgs> {}.bash
> +, makeWrapper ? import <nixpkgs> {}.makeWrapper
> +, pkgs ? import <nixpkgs> {}
> +}:
> +
> +pkgs.stdenv.mkDerivation rec {

if this is a Go package, you should use the Go build helpers.

https://nixos.org/manual/nixpkgs/unstable/#sec-language-go
