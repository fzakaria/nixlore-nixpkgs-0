From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onedrive: 2.5.5 -> 2.5.6
Date: Sun, 28 Sep 2025 16:50:26 +0000
Message-ID: <446941.patch.28733b52b61b@nixpkgs.nixlore.dev>
In-Reply-To: <446941@nixpkgs.nixlore.dev>
References: <446941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446941/commits/28733b52b61b1abe9c62cee5a0963f82c1a50b6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abraunegg/onedrive/compare/v2.5.5...v2.5.6
(cherry picked from commit 734a6421c46ff7c4864c6da0d5deb28fb2458ce3)
---
 pkgs/by-name/on/onedrive/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 83024838f9ee..6b62cea24c5a 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   sqlite,
   stdenv,
+  dbus,
   systemd,
   testers,
   # Boolean flags
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "onedrive";
-  version = "2.5.5";
+  version = "2.5.6";
 
   src = fetchFromGitHub {
     owner = "abraunegg";
     repo = "onedrive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SoTkphmxWVAeSfqO7Vqm8bdPAP1hK57zFNR6N5elEOM=";
+    hash = "sha256-AFaz1RkrtsdTZfaWobdcADbzsAhbdCzJPkQX6Pa7hN8=";
   };
 
   outputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
+    dbus
     libnotify
     sqlite
   ]
