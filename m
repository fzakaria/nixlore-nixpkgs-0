From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glow-lang: fix version
Date: Sat, 22 Aug 2026 23:14:57 +0000
Message-ID: <555540.patch.0ff30df42093@nixpkgs.nixlore.dev>
In-Reply-To: <555540@nixpkgs.nixlore.dev>
References: <555540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555540/commits/0ff30df420934a2621fe56bbcf860d16f87cb37d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/glow-lang.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
index ddff92a87473..a542ef2377f5 100644
--- a/pkgs/development/compilers/gerbil/glow-lang.nix
+++ b/pkgs/development/compilers/gerbil/glow-lang.nix
@@ -9,7 +9,7 @@
 
 rec {
   pname = "glow-lang";
-  version = "unstable-2023-12-04";
+  version = "0.3.2-unstable-2023-12-04";
   git-version = "0.3.2-237-g08d849ad";
   softwareName = "Glow";
   gerbil-package = "mukn/glow";
