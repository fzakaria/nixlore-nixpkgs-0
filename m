From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 9.2.0782 -> 9.2.0995
Date: Sun, 23 Aug 2026 15:28:52 +0000
Message-ID: <555777.patch.fdad18fafeb2@nixpkgs.nixlore.dev>
In-Reply-To: <555777@nixpkgs.nixlore.dev>
References: <555777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555777/commits/fdad18fafeb2969d913b37b3056889e616ea5fc6
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes CVE-2026-73070 through CVE-2026-73078.

https://redirect.github.com/vim/vim/releases/tag/v9.2.0995

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index c2fc4ba41814..e62ae5c496e2 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.0782";
+  version = "9.2.0995";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-D4IyDgl1JdmumDzO0uMg2LhoSnFUeqhcMJ6ImC17wzs=";
+    hash = "sha256-NkiyjBLpjCdBXkh39npnwV79wDrND8ERtTGMPaCBQd4=";
   };
 
   enableParallelBuilding = true;
