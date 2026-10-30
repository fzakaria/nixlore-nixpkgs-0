From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vim: 9.2.1129 -> 9.2.1164
Date: Fri, 30 Oct 2026 22:42:15 +0000
Message-ID: <581166.patch.ba838d7a4485@nixpkgs.nixlore.dev>
In-Reply-To: <581166@nixpkgs.nixlore.dev>
References: <581166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581166/commits/ba838d7a448534b79bf2308e4945c56bd74811b8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/vim/vim/compare/v9.2.1129...v9.2.1164

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a82681059e8e50ddc71b1e6ab03e10a8bbe4671c)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 0bd89435df2c..35625dd042ab 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.1129";
+  version = "9.2.1164";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-g+u7RSnktrsb2k7luOlCFQ4VNPGFTWAX5qQnkngwb5w=";
+    hash = "sha256-Ymtq7+egq8OydTdzHP/q14MK6p+crKlQwduJ27oDbNU=";
   };
 
   enableParallelBuilding = true;
