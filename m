From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrony: drop texinfo dependency
Date: Fri, 27 Feb 2026 06:43:29 +0000
Message-ID: <494612.patch.c27564da35ff@nixpkgs.nixlore.dev>
In-Reply-To: <494612@nixpkgs.nixlore.dev>
References: <494612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494612/commits/c27564da35ff3e09fa15cb36d52f3f5ce6ae67f2
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Texinfo documentation was dropped upstream in version 2.4
  https://gitlab.com/chrony/chrony/-/blob/master/NEWS?ref_type=heads#L432
---
 pkgs/by-name/ch/chrony/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 1eaa29e7adcf..15905539e62c 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -5,7 +5,6 @@
   pkg-config,
   gnutls,
   libedit,
-  texinfo,
   libcap,
   libseccomp,
   pps-tools,
@@ -31,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gnutls
     libedit
-    texinfo
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap
