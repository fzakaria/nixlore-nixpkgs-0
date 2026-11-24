From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-native: 0.17.6 -> 0.17.7
Date: Tue, 24 Nov 2026 11:49:54 +0000
Message-ID: <592538.patch.1a8d122ffa2c@nixpkgs.nixlore.dev>
In-Reply-To: <592538@nixpkgs.nixlore.dev>
References: <592538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592538/commits/1a8d122ffa2c0084ab5ef51851a1b3834f5ec0f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-native/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sentry-native/package.nix b/pkgs/by-name/se/sentry-native/package.nix
index e03b3b092519..69e45d6d7ef8 100644
--- a/pkgs/by-name/se/sentry-native/package.nix
+++ b/pkgs/by-name/se/sentry-native/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sentry-native";
-  version = "0.17.6";
+  version = "0.17.7";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-native";
     tag = finalAttrs.version;
-    hash = "sha256-iFEGCUkTaJ0YN2fKCGGgo3TJSFsFuF0Gzqje+5FgPcs=";
+    hash = "sha256-qESxdO7h/Q2/9ZVVICX+iJD3uTrQaBmni6sLwGkqKig=";
   };
 
   nativeBuildInputs = [
