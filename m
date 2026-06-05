From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] kdePackages.kpackage: add `man` output
Date: Fri, 05 Jun 2026 03:11:00 +0000
Message-ID: <528199.patch.baf077be56cb@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/baf077be56cbbfed6c82a794e30a14c6cda0d27c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kpackage/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/frameworks/kpackage/default.nix b/pkgs/kde/frameworks/kpackage/default.nix
index e157497a63f5..e16e63c3e399 100644
--- a/pkgs/kde/frameworks/kpackage/default.nix
+++ b/pkgs/kde/frameworks/kpackage/default.nix
@@ -2,5 +2,10 @@
 mkKdeDerivation {
   pname = "kpackage";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta.mainProgram = "kpackagetool6";
 }
