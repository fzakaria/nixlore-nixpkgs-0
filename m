From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-reader: 1.3.1 -> 1.3.2
Date: Fri, 20 Nov 2026 19:16:15 +0000
Message-ID: <590969.patch.c6524e92b731@nixpkgs.nixlore.dev>
In-Reply-To: <590969@nixpkgs.nixlore.dev>
References: <590969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590969/commits/c6524e92b7314ac41565248638852dfa6b18a242
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-reader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-reader/package.nix b/pkgs/by-name/fl/fluent-reader/package.nix
index 4ccb81094f39..da080936e86d 100644
--- a/pkgs/by-name/fl/fluent-reader/package.nix
+++ b/pkgs/by-name/fl/fluent-reader/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "fluent-reader";
-  version = "1.3.1";
+  version = "1.3.2";
   src = fetchurl {
     url = "https://github.com/yang991178/fluent-reader/releases/download/v${finalAttrs.version}/Fluent.Reader.${finalAttrs.version}.AppImage";
-    hash = "sha256-EQt8N2EaPqypLOfhdJkDdsWqkk93wa0OqBfqZ0qSLws=";
+    hash = "sha256-VVvWCfQTH1+Z6JIH6vZe6TaDkWrK3lAyCDV4P32060o=";
   };
 
   extraInstallCommands = ''
