From: "bqrry4" <alexandru.panish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: 5.0-rc1 -> 5.0-unstable rev 8451c40
Date: Sat, 14 Nov 2026 21:28:37 +0000
Message-ID: <588357.patch.2aa60cfadfd5@nixpkgs.nixlore.dev>
In-Reply-To: <588357@nixpkgs.nixlore.dev>
References: <588357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588357/commits/2aa60cfadfd5925ea9cc7b9db58140a7c367846f
X-GitHub-Login: Bqrry4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index 48c7ec56369b..01657c01a236 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "finit";
-  version = "5.0-rc1";
+  version = "5.0-unstable-2026-11-14";
 
   src = fetchFromGitHub {
     owner = "finit-project";
     repo = "finit";
-    tag = finalAttrs.version;
-    hash = "sha256-RN1ec0SNsajmcKGFWkot550wXDCub71MDto0KsLovcY=";
+    rev = "8451c4087aeb8a51d9d1c896f85f3b933a6188a6";
+    hash = "sha256-FreDQtKemQxGbn+yvfsS8iwrpGYwQm4zIgU0Wzy21lc=";
   };
 
   postPatch = ''
