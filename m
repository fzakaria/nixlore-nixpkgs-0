From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: 2.6.5 -> 2.7.0
Date: Sun, 26 Oct 2025 15:22:31 +0000
Message-ID: <455905.patch.d02ff31b1213@nixpkgs.nixlore.dev>
In-Reply-To: <455905@nixpkgs.nixlore.dev>
References: <455905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455905/commits/d02ff31b1213a4988fb2f2261ec65ea030aeb50e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 051b0fb7e266..5e305778c062 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -44,23 +44,15 @@
 
 stdenv.mkDerivation rec {
   pname = "far2l";
-  version = "2.6.5";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "v_${version}";
-    sha256 = "sha256-a/k36O19z/lHnETOGIbTJ7BNAI5zOQxVUSp+nIM08i4=";
+    tag = "v_${version}";
+    hash = "sha256-pqyAZtVeE3awejx1/glJgAQN6fjAe4YHJX/fLHlF1+Y=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "cmake4-fix";
-      url = "https://github.com/elfmz/far2l/commit/97ac0a3a0f29110a330d8f8634775e024561e817.patch?full_index=1";
-      hash = "sha256-LlCKgFPxoRrb2nD+PARsJCpUXqMO0rLyNbuvLh949fU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
