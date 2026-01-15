From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtappinstancemanager: 1.3.1 -> 1.3.2
Date: Thu, 15 Jan 2026 00:04:21 +0000
Message-ID: <480210.patch.b5447786235e@nixpkgs.nixlore.dev>
In-Reply-To: <480210@nixpkgs.nixlore.dev>
References: <480210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480210/commits/b5447786235efb5ef813fb1213a005b108a19b34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtappinstancemanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtappinstancemanager/package.nix b/pkgs/by-name/qt/qtappinstancemanager/package.nix
index aba0d222c3a4..050d1345602f 100644
--- a/pkgs/by-name/qt/qtappinstancemanager/package.nix
+++ b/pkgs/by-name/qt/qtappinstancemanager/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtappinstancemanager";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "oclero";
     repo = "qtappinstancemanager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+YkvWv5ss4O1WLDmwpueuRY72tTdXTLZeg8pVL4R3Ag=";
+    hash = "sha256-jWOuI5pjKdDtvQMVAOrj/hWRAjsal/01H9Va2reEbos=";
   };
 
   nativeBuildInputs = [
