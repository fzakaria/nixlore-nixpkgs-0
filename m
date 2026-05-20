From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: Add missing dependencies
Date: Wed, 20 May 2026 05:56:42 +0000
Message-ID: <511906.c4494976157@nixpkgs.nixlore.dev>
In-Reply-To: <511906@nixpkgs.nixlore.dev>
References: <511906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511906#issuecomment-4494976157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You force-pushed that commit in Debian, so it now fell out of their cache and isn't fetchable.  Please, don't fetch such transient commits from nixpkgs.  Was it this one which we need to apply now?
```diff
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -55,2 +55,2 @@ stdenv.mkDerivation (finalAttrs: {
-      url = "https://salsa.debian.org/debian/devscripts/-/commit/dbb258ea17749e2d102d4d181fe2709bda5584e7.patch";
-      hash = "sha256-+/E1UhxKk4PYD1bO1kI0qjfBpcMoFbo3xiY45IQ/FWU=";
+      url = "https://salsa.debian.org/debian/devscripts/-/commit/e8fb22f6d8d7a916f66ca87fa252d03af6270105.patch";
+      hash = "sha256-RuhfAqwRJK35sCybs81f4v6jTiwFjDWc9oetu6apMg0=";
```
