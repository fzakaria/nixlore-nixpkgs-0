From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-04-24 -> 0-unstable-2026-06-18
Date: Tue, 07 Jul 2026 11:48:21 +0000
Message-ID: <539241.patch.6b431842eecb@nixpkgs.nixlore.dev>
In-Reply-To: <539241@nixpkgs.nixlore.dev>
References: <539241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539241/commits/6b431842eecb136ff2c308e365c12092a064cc4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecde770beb0a673e53c5c853c19ba8daaf33d283)
---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 4efeb67baa5a..a7c4e463704e 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-04-24";
+  version = "0-unstable-2026-06-18";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "2b66a5bf50b05c68897ab80a17d41d9611d16a1d";
-    hash = "sha256-cunSKWjOx+R0gTJic1DJRVHx0RG+vXCagbf8kmTrVKY=";
+    rev = "697cf46425794c49fe9bb2b42550a58ddcac67a1";
+    hash = "sha256-6pLDWPWKxVCGFZr/GhE7BegG86Zbgkw92S5lVMsvtHs=";
   };
 
   pyproject = true;
