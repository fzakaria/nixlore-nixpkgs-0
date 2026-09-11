From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatten-references-graph: add license
Date: Fri, 11 Sep 2026 03:57:21 +0000
Message-ID: <562123.patch.4d6c87838b7b@nixpkgs.nixlore.dev>
In-Reply-To: <562123@nixpkgs.nixlore.dev>
References: <562123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562123/commits/4d6c87838b7b7efe6071adc5433905b4aaeda323
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatten-references-graph/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flatten-references-graph/package.nix b/pkgs/by-name/fl/flatten-references-graph/package.nix
index 0a0ef73f1dda..a99093464653 100644
--- a/pkgs/by-name/fl/flatten-references-graph/package.nix
+++ b/pkgs/by-name/fl/flatten-references-graph/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
   nix-gitignore,
   python3Packages,
@@ -34,4 +35,6 @@ pythonPackages.buildPythonApplication {
   passthru = {
     dev-shell = callPackage ./dev-shell.nix { };
   };
+
+  meta.license = lib.licenses.mit;
 }
