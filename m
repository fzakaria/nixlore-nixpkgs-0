From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: 0.8.13 -> 0.8.14
Date: Tue, 21 Jul 2026 12:39:35 +0000
Message-ID: <544207.patch.0f2e0fad95db@nixpkgs.nixlore.dev>
In-Reply-To: <544207@nixpkgs.nixlore.dev>
References: <544207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544207/commits/0f2e0fad95dbd67da5f6dd008f90b713dcc15be6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toybox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index b9f7c3fe57b8..cf2f773ca962 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -17,13 +17,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toybox";
-  version = "0.8.13";
+  version = "0.8.14";
 
   src = fetchFromGitHub {
     owner = "landley";
     repo = "toybox";
     tag = finalAttrs.version;
-    hash = "sha256-b5sigIxyg4T4wVc5z8Das+RdEXmNBPFsXpWwXxU/ERE=";
+    hash = "sha256-46iKwUSIQ4M9ZL86e4rY4hGcz8y06HZMC0mvNp3jR1s=";
   };
 
   depsBuildBuild = optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
