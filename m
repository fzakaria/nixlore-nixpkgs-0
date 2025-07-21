From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] madonctl: 2.3.2 -> 3.0.3
Date: Mon, 21 Jul 2025 08:53:14 +0000
Message-ID: <427094.patch.8234d8967021@nixpkgs.nixlore.dev>
In-Reply-To: <427094@nixpkgs.nixlore.dev>
References: <427094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427094/commits/8234d8967021a93a6e4fc54ea8115dfd804c8d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/madonctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/madonctl/package.nix b/pkgs/by-name/ma/madonctl/package.nix
index 69c60bdab649..adc4acc4c3c5 100644
--- a/pkgs/by-name/ma/madonctl/package.nix
+++ b/pkgs/by-name/ma/madonctl/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "madonctl";
-  version = "2.3.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "McKael";
     repo = "madonctl";
     rev = "v${version}";
-    hash = "sha256-mo185EKjLkiujAKcAFM1XqkXWvcfYbnv+r3dF9ywaf8=";
+    hash = "sha256-R/es9QVTBpLiCojB/THWDkgQcxexyX/iH9fF3Q2tq54=";
   };
 
   vendorHash = null;
