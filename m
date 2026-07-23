From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsnes2: 2.1.1 -> 2.2.2
Date: Thu, 23 Jul 2026 05:53:09 +0000
Message-ID: <544778.patch.c7ac88e3cc2a@nixpkgs.nixlore.dev>
In-Reply-To: <544778@nixpkgs.nixlore.dev>
References: <544778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544778/commits/c7ac88e3cc2aedcfccc8ac7c7ce0ff4336d4b4cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsnes2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index 1de3485aa40b..fd0af619af0f 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -6,13 +6,13 @@
 
 pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "zsnes2";
-  version = "2.1.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "zsnes";
     tag = finalAttrs.version;
-    hash = "sha256-jH1NoodprQlUSJHWz0gjM6LdgJtE6AvQ6/7hQQCUl5U=";
+    hash = "sha256-GmfCqMwdGVlWlmWKYjpgdnH79nh6R0wsIujRTpABj44=";
   };
 
   nativeBuildInputs = [
