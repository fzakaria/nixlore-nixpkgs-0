From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oracle.oracle-java: 27.0.0 -> 27.0.1
Date: Wed, 25 Nov 2026 14:38:33 +0000
Message-ID: <593103.patch.9e52a8322a79@nixpkgs.nixlore.dev>
In-Reply-To: <593103@nixpkgs.nixlore.dev>
References: <593103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593103/commits/9e52a8322a7983865af1f6c8958d3ada0b9f3e25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/oracle.oracle-java/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
index 3ed90c3d9e28..95995abb3b8e 100644
--- a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
   mktplcRef = {
     name = "oracle-java";
     publisher = "oracle";
-    version = "27.0.0";
-    hash = "sha256-yXe07ZspiIN336DTqgzu8TbY5TC8vZ4XFIW4kr/WU0E=";
+    version = "27.0.1";
+    hash = "sha256-ebyCXZOx0HZzylMGL9/Uzthbkz9HkitkojQL5XF+iZU=";
   };
 
   meta = {
