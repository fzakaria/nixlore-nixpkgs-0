From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faad2: 2.11.3 -> 2.11.4
Date: Tue, 06 Oct 2026 21:41:42 +0000
Message-ID: <571071.patch.379f3a48a2a8@nixpkgs.nixlore.dev>
In-Reply-To: <571071@nixpkgs.nixlore.dev>
References: <571071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571071/commits/379f3a48a2a86a29c065ceeb508e78670ab3c5da
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/knik0/faad2/releases/tag/2.11.4
---
 pkgs/by-name/fa/faad2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index 17e5fdc37b94..5b84b12baba9 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faad2";
-  version = "2.11.3";
+  version = "2.11.4";
 
   src = fetchFromGitHub {
     owner = "knik0";
     repo = "faad2";
     rev = finalAttrs.version;
-    hash = "sha256-39CMBSnGkOS6E5sSi2t70nWJHTFsaNx02gu8zQNVgiA=";
+    hash = "sha256-luBimrRvTMb1yo9ZXka2n2YJqmDtymR7ImbEcXqs7dE=";
   };
 
   outputs = [
