From: "ntsk" <ntsk@ntsk.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-vcl: 0.4.0 -> 0.4.1
Date: Thu, 10 Sep 2026 19:17:54 +0000
Message-ID: <561979.patch.151c57af1819@nixpkgs.nixlore.dev>
In-Reply-To: <561979@nixpkgs.nixlore.dev>
References: <561979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561979/commits/151c57af181912b5af9afe82307f818f24d85faa
X-GitHub-Login: ntsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 238644870d58..c1785f07a8e8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3362,9 +3362,9 @@
   };
 
   vcl = rec {
-    version = "0.4.0";
+    version = "0.4.1";
     url = "github:ntsk/tree-sitter-vcl?ref=v${version}";
-    hash = "sha256-qV+Ww5pzUHxmv9R6zIJDcLZnHLHL6xi3EZoRlhzgISQ=";
+    hash = "sha256-KnEB2iLjw8wIXAsDPVg+w+YEI/UzlgSftPUMpS6hQEQ=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
