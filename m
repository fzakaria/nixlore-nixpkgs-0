From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] kdePackages.kate: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:10:46 +0000
Message-ID: <528199.patch.8ffd6d2e3796@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/8ffd6d2e3796f4c949fe12d33b960d157693c836
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kate/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/kate/default.nix b/pkgs/kde/gear/kate/default.nix
index 622787ac3877..292a2491f66f 100644
--- a/pkgs/kde/gear/kate/default.nix
+++ b/pkgs/kde/gear/kate/default.nix
@@ -1,4 +1,10 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kate";
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
 }
