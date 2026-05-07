From: "ntsk" <ntsk@ntsk.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars.tree-sitter-vcl: 0.3.1 -> 0.4.0
Date: Thu, 07 May 2026 14:53:09 +0000
Message-ID: <517714.patch.4806a61f18b2@nixpkgs.nixlore.dev>
In-Reply-To: <517714@nixpkgs.nixlore.dev>
References: <517714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517714/commits/4806a61f18b2b8fc77aa762654cd9e993847580b
X-GitHub-Login: ntsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 391e02ff56f6..0a5ede948cce 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2956,9 +2956,9 @@
   };
 
   vcl = rec {
-    version = "0.3.1";
+    version = "0.4.0";
     url = "github:ntsk/tree-sitter-vcl?ref=v${version}";
-    hash = "sha256-aqEKHAb/ILoVAG2h/VuAn83HRZamrEgcjIGPatcQCfI=";
+    hash = "sha256-qV+Ww5pzUHxmv9R6zIJDcLZnHLHL6xi3EZoRlhzgISQ=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
