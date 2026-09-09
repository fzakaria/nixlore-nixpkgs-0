From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: 1.9.0-Jumbo-1-unstable-2026-07-07 -> 1.9.0-Jumbo-1-unstable-2026-08-02
Date: Wed, 09 Sep 2026 14:38:16 +0000
Message-ID: <561625.patch.b47f91cfc520@nixpkgs.nixlore.dev>
In-Reply-To: <561625@nixpkgs.nixlore.dev>
References: <561625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561625/commits/b47f91cfc52042113d2ba84a55eec8fe36143d28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 0a95f2b97525..6b149f3adef2 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation {
   pname = "john";
-  version = "1.9.0-Jumbo-1-unstable-2026-07-07";
+  version = "1.9.0-Jumbo-1-unstable-2026-08-02";
 
   src = fetchFromGitHub {
     owner = "openwall";
     repo = "john";
-    rev = "b544069b36ac166fb0a2fb19d0dc144ca72da6bb";
-    hash = "sha256-dSdezI0+WSufYVLNChNJQ04VzuKczbfBLrI/5smR1fA=";
+    rev = "9a336d800a091bec9650c29282485145f31c9ffc";
+    hash = "sha256-6UM2C1nyo6a/3fjgRjWE+4foaUf/SNrjDrVoGGL+XIA=";
   };
 
   patches = lib.optionals withOpenCL [
