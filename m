From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsanalyzer: 0.2.2 -> 0.3.0
Date: Tue, 28 Jul 2026 03:26:06 +0000
Message-ID: <546538.patch.1b3c876496cc@nixpkgs.nixlore.dev>
In-Reply-To: <546538@nixpkgs.nixlore.dev>
References: <546538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546538/commits/1b3c876496cc4b0a447c09a1ec98aaf91a088fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsanalyzer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlsanalyzer/package.nix b/pkgs/by-name/tl/tlsanalyzer/package.nix
index 4eec25970fb5..2d6ba1f7546c 100644
--- a/pkgs/by-name/tl/tlsanalyzer/package.nix
+++ b/pkgs/by-name/tl/tlsanalyzer/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsanalyzer";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "csnp";
     repo = "tls-analyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JrQqsDeucekAIc4gXGF5F2iq5UlHG3o6b43zwMdkzTs=";
+    hash = "sha256-Lk68aSHG1m0tEk+ggR6mgtFtKi8yy/whRoLRG5OqAkw=";
   };
 
   vendorHash = "sha256-CPdAinTb3Yd7dPvDiTHrKk/xeJnO0aAYETWMkf34yWI=";
