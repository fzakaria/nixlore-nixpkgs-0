From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: 0-unstable-2025-05-22 -> 0-unstable-2025-07-07
Date: Wed, 16 Jul 2025 10:04:11 +0000
Message-ID: <425743.patch.113cf9e1aa31@nixpkgs.nixlore.dev>
In-Reply-To: <425743@nixpkgs.nixlore.dev>
References: <425743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425743/commits/113cf9e1aa31049668ddc4f2299243f935965c5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfive/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
index 38b3005bbc0c..c898938becfe 100644
--- a/pkgs/development/libraries/libfive/default.nix
+++ b/pkgs/development/libraries/libfive/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "libfive";
-  version = "0-unstable-2025-05-22";
+  version = "0-unstable-2025-07-07";
 
   src = fetchFromGitHub {
     owner = "libfive";
     repo = "libfive";
-    rev = "daa458279121a95b51482508bcfa906d6227442e";
-    hash = "sha256-YPP3ZSMDCQgeOPugRPmZCDI9iesIMwnU7Xu8yGwV9JM=";
+    rev = "ba841d3ba91b885ba19c40e382d6ae6f3534a4b5";
+    hash = "sha256-YVqP4k8KBLMYZOuWYLXijZBEiNGhQaaVNBVQtpIgvjc=";
   };
 
   nativeBuildInputs = [
