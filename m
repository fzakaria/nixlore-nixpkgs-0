From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli-tips: 0-unstable-2025-06-13 -> 0-unstable-2026-03-29
Date: Sat, 04 Apr 2026 19:40:59 +0000
Message-ID: <506726.patch.d0448fa3beec@nixpkgs.nixlore.dev>
In-Reply-To: <506726@nixpkgs.nixlore.dev>
References: <506726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506726/commits/d0448fa3beec7764fe1c833b7017ec0e7068cc58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli-tips/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
index df70e999ec21..06bf92100b15 100644
--- a/pkgs/by-name/cl/cli-tips/package.nix
+++ b/pkgs/by-name/cl/cli-tips/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cli-tips";
-  version = "0-unstable-2025-06-13";
+  version = "0-unstable-2026-03-29";
 
   src = fetchFromGitHub {
     owner = "cli-stuff";
     repo = "cli-tips";
-    rev = "be62dcd3fef8a32166775d90c5538a18bf7fed94";
-    hash = "sha256-irl9TXk+8ME8dXQmsYR13uIlqFyZyUgREXROxeX65VY=";
+    rev = "0268e0e3a8eddf21a61a4d21be3b5b81629b14b4";
+    hash = "sha256-Pjb3p2EIM+7fz83t9QTjSeFoxbvDYWTYoxtJ0MAMB2s=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
