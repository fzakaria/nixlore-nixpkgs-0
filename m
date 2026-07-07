From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-06-18 -> 0-unstable-2026-06-23
Date: Tue, 07 Jul 2026 13:43:38 +0000
Message-ID: <539275.patch.346f0d7c1dfa@nixpkgs.nixlore.dev>
In-Reply-To: <539275@nixpkgs.nixlore.dev>
References: <539275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539275/commits/346f0d7c1dfae5cfe8efd187a95a0fb607f25015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4bbdf71a8151afca9db5ab53e84e9d2d0d30b59)
---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index a7c4e463704e..fbbf7f2a3df1 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-06-18";
+  version = "0-unstable-2026-06-23";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "697cf46425794c49fe9bb2b42550a58ddcac67a1";
-    hash = "sha256-6pLDWPWKxVCGFZr/GhE7BegG86Zbgkw92S5lVMsvtHs=";
+    rev = "f525f4c11422e8d556f8ff5564c5ce7180570f20";
+    hash = "sha256-QPr1ryiT/OfBOEcIghGOgqKlu2iNLglWmZoWs6BLyvU=";
   };
 
   pyproject = true;
