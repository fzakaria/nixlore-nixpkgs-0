From: "ntsk" <ntsk@ntsk.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter-grammars.tree-sitter-vcl: init at 0.3.1
Date: Thu, 07 May 2026 14:53:08 +0000
Message-ID: <517714.patch.af9356139c44@nixpkgs.nixlore.dev>
In-Reply-To: <517714@nixpkgs.nixlore.dev>
References: <517714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517714/commits/af9356139c44013f96c8ab5e262f7a257d5530ef
X-GitHub-Login: ntsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      |  6 ++++++
 .../tr/tree-sitter/grammars/grammar-sources.nix      | 12 ++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2a041719c32e..b1ea1384fcd5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20867,6 +20867,12 @@
     githubId = 1839979;
     name = "Niklas Thörne";
   };
+  ntsk = {
+    email = "ntsk@ntsk.jp";
+    github = "ntsk";
+    githubId = 5681281;
+    name = "ntsk";
+  };
   nudelsalat = {
     email = "nudelsalat@clouz.de";
     name = "Fabian Dreßler";
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index a80cde29fbb1..391e02ff56f6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2955,6 +2955,18 @@
     };
   };
 
+  vcl = rec {
+    version = "0.3.1";
+    url = "github:ntsk/tree-sitter-vcl?ref=v${version}";
+    hash = "sha256-aqEKHAb/ILoVAG2h/VuAn83HRZamrEgcjIGPatcQCfI=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        ntsk
+      ];
+    };
+  };
+
   vento = {
     version = "0-unstable-2026-02-23";
     url = "github:ventojs/tree-sitter-vento";
