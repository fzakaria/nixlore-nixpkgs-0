From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2025-05-13 -> 0-unstable-2025-10-06
Date: Thu, 09 Oct 2025 02:12:06 +0000
Message-ID: <450145.patch.b6aea889965f@nixpkgs.nixlore.dev>
In-Reply-To: <450145@nixpkgs.nixlore.dev>
References: <450145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450145/commits/b6aea889965fd526caceaca2afa743c4281753c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index d75683ff95ff..167f39b29877 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2025-05-13";
+  version = "0-unstable-2025-10-06";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "00a277838ac0adb2165625129769c78d518a7215";
-    hash = "sha256-CSQyVnjyoSNwQlVXhpqjTGJ8psV9z0m2+ZOWUh6Dhm0=";
+    rev = "448707201101635eb4a56911d2d45f5b36e4a3cd";
+    hash = "sha256-tCNuF+WbukSL9Sp8mCdjJUMRV4hlbCDsrMdpe8Xi84U=";
   };
 
   doCheck = true;
