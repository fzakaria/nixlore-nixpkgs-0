From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-reader: 1.3.0 -> 1.3.1
Date: Tue, 27 Oct 2026 18:29:01 +0000
Message-ID: <579747.patch.8dcee510b903@nixpkgs.nixlore.dev>
In-Reply-To: <579747@nixpkgs.nixlore.dev>
References: <579747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579747/commits/8dcee510b903a8af81abffddf38aed9df2c493d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-reader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-reader/package.nix b/pkgs/by-name/fl/fluent-reader/package.nix
index 44861f21bc78..4ccb81094f39 100644
--- a/pkgs/by-name/fl/fluent-reader/package.nix
+++ b/pkgs/by-name/fl/fluent-reader/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "fluent-reader";
-  version = "1.3.0";
+  version = "1.3.1";
   src = fetchurl {
     url = "https://github.com/yang991178/fluent-reader/releases/download/v${finalAttrs.version}/Fluent.Reader.${finalAttrs.version}.AppImage";
-    hash = "sha256-glpe0zEpZ9+tcUSK2BI+AWAwcdt2RNQYnSDbGQV20eQ=";
+    hash = "sha256-EQt8N2EaPqypLOfhdJkDdsWqkk93wa0OqBfqZ0qSLws=";
   };
 
   extraInstallCommands = ''
