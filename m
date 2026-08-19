From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faad2: 2.11.2 -> 2.11.3
Date: Wed, 19 Aug 2026 07:38:54 +0000
Message-ID: <554211.patch.8a9c8f3b09df@nixpkgs.nixlore.dev>
In-Reply-To: <554211@nixpkgs.nixlore.dev>
References: <554211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554211/commits/8a9c8f3b09df063adc989357254f0924deb02985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faad2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index 1fc7d3a54261..17e5fdc37b94 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faad2";
-  version = "2.11.2";
+  version = "2.11.3";
 
   src = fetchFromGitHub {
     owner = "knik0";
     repo = "faad2";
     rev = finalAttrs.version;
-    hash = "sha256-JvmblrmE3doUMUwObBN2b+Ej+CDBWNemBsyYSCXGwo8=";
+    hash = "sha256-39CMBSnGkOS6E5sSi2t70nWJHTFsaNx02gu8zQNVgiA=";
   };
 
   outputs = [
