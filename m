From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 16.1.4 -> 16.1.5
Date: Fri, 20 Nov 2026 05:56:09 +0000
Message-ID: <590744.patch.b422888c6bfd@nixpkgs.nixlore.dev>
In-Reply-To: <590744@nixpkgs.nixlore.dev>
References: <590744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590744/commits/b422888c6bfda9ec963612cd0629620c91dfb75a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 073724202e6e..ab5f081ef028 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groonga";
-  version = "16.1.4";
+  version = "16.1.5";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/groonga/groonga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ujZFBwLyoJTPaLOZ6a2tnLDmnXlqGaSc1kK1WnEK3z4=";
+    hash = "sha256-966EPoCuxKi4N0O1cMD4L/5Ek5QF2whD8G7NYZCAFHY=";
   };
 
   patches = [
