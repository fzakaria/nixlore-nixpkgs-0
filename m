From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] vim: 9.2.1001 -> 9.2.1129
Date: Tue, 03 Nov 2026 22:51:33 +0000
Message-ID: <582862.patch.5996a9cd0520@nixpkgs.nixlore.dev>
In-Reply-To: <582862@nixpkgs.nixlore.dev>
References: <582862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582862/commits/5996a9cd052046e3faf0614c6bfbde58b2cc3f61
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69456d3730af237f10236d426654c9e97da302ce)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 982165c32c29..0bd89435df2c 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.1001";
+  version = "9.2.1129";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-dV1rqGt10gNb2jBABfaLQ5Noqt8hb0WcCBBSChDfAFA=";
+    hash = "sha256-g+u7RSnktrsb2k7luOlCFQ4VNPGFTWAX5qQnkngwb5w=";
   };
 
   enableParallelBuilding = true;
