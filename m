From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] kdePackages.kde-cli-tool: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:10:48 +0000
Message-ID: <528199.patch.7a7107591493@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/7a710759149361a87d90f49811b244db9d517bac
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kde-cli-tools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/kde-cli-tools/default.nix b/pkgs/kde/plasma/kde-cli-tools/default.nix
index 45b3040e6d9f..088b570958b5 100644
--- a/pkgs/kde/plasma/kde-cli-tools/default.nix
+++ b/pkgs/kde/plasma/kde-cli-tools/default.nix
@@ -5,5 +5,11 @@
 mkKdeDerivation {
   pname = "kde-cli-tools";
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   extraBuildInputs = [ qtsvg ];
 }
