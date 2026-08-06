From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsanalyzer: 0.3.0 -> 0.4.1
Date: Thu, 06 Aug 2026 10:21:40 +0000
Message-ID: <549833.patch.51dfe6971d8d@nixpkgs.nixlore.dev>
In-Reply-To: <549833@nixpkgs.nixlore.dev>
References: <549833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549833/commits/51dfe6971d8dcc1356201a6dc523682eb4e9a734
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsanalyzer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlsanalyzer/package.nix b/pkgs/by-name/tl/tlsanalyzer/package.nix
index 2d6ba1f7546c..63fae41cbfc2 100644
--- a/pkgs/by-name/tl/tlsanalyzer/package.nix
+++ b/pkgs/by-name/tl/tlsanalyzer/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsanalyzer";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "csnp";
     repo = "tls-analyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lk68aSHG1m0tEk+ggR6mgtFtKi8yy/whRoLRG5OqAkw=";
+    hash = "sha256-qswwS4ZNWyda38zI+1+WYOk4XVuXIO76E2+NfcvUy7s=";
   };
 
   vendorHash = "sha256-CPdAinTb3Yd7dPvDiTHrKk/xeJnO0aAYETWMkf34yWI=";
