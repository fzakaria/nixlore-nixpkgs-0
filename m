From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: 1.16.4 -> 1.16.6
Date: Thu, 10 Dec 2026 17:19:39 +0000
Message-ID: <600426.patch.e4e6019bd389@nixpkgs.nixlore.dev>
In-Reply-To: <600426@nixpkgs.nixlore.dev>
References: <600426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600426/commits/e4e6019bd3890fa56b6d7684a18f4e73b52ae14f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-1.16.6/NEWS
diff: https://gitlab.freedesktop.org/dbus/dbus/-/compare/dbus-1.16.4...dbus-1.16.6

Fixes: CVE-2026-143951, CVE-2026-143952
(cherry picked from commit 5d7958becbe4a76b442709146576f8284fee72bb)
---
 pkgs/by-name/db/dbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index bcf09801a004..40867c1de22d 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbus";
-  version = "1.16.4";
+  version = "1.16.6";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus/dbus-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-0IsFUmwst5ZqX7eSENYRKxrKPRNfMVwbMC4UtLApfaw=";
+    sha256 = "sha256-siiGVI7CGiqDR7R/MvC5fskRxMrIbEIdwemsUu1NNUo=";
   };
 
   patches = [
