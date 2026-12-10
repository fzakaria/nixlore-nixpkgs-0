From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-native: 0.17.7 -> 0.17.8
Date: Thu, 10 Dec 2026 10:14:09 +0000
Message-ID: <600269.patch.b63c7ca08e6f@nixpkgs.nixlore.dev>
In-Reply-To: <600269@nixpkgs.nixlore.dev>
References: <600269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600269/commits/b63c7ca08e6f600c9034e88c68ee3553c123bc53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210101409.q5aKwyc0CHZPdzC7FDm8EbpKSCTzF08BB7wuQ8fZpxY@z>

---
 pkgs/by-name/se/sentry-native/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sentry-native/package.nix b/pkgs/by-name/se/sentry-native/package.nix
index 69e45d6d7ef8..11f2335a685c 100644
--- a/pkgs/by-name/se/sentry-native/package.nix
+++ b/pkgs/by-name/se/sentry-native/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sentry-native";
-  version = "0.17.7";
+  version = "0.17.8";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-native";
     tag = finalAttrs.version;
-    hash = "sha256-qESxdO7h/Q2/9ZVVICX+iJD3uTrQaBmni6sLwGkqKig=";
+    hash = "sha256-qzAUGgv3T4D3Xc1WRlytZgy5i0ffVT843fLEGxfKsUM=";
   };
 
   nativeBuildInputs = [
