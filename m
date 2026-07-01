From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2ladspa: 2.85.5 -> 2.85.9
Date: Wed, 01 Jul 2026 09:04:15 +0000
Message-ID: <537332.patch.137c85c417f4@nixpkgs.nixlore.dev>
In-Reply-To: <537332@nixpkgs.nixlore.dev>
References: <537332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537332/commits/137c85c417f4d6cc9dcbe540a21335762d5ca4df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 60296db0ac76..59d1aa91d4c5 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -24,13 +24,13 @@
 
 let
 
-  version = "2.85.5";
+  version = "2.85.9";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     tag = version;
-    hash = "sha256-QKCyOiYGLh67lS0WS+LCCl/edhl/A+zccCWyWRTV1vM=";
+    hash = "sha256-aUIbvMShhzi0QmFwZUOodzl3BY5TGt3TdquSeZ44C2k=";
     fetchSubmodules = true;
   };
 
