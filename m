From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] kdePackages.kwalletmanager: add `doc` output
Date: Fri, 05 Jun 2026 03:11:02 +0000
Message-ID: <528199.patch.94d164a848c6@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/94d164a848c682e37cb4bb8c4a024d25b30eef04
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kwalletmanager/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/kwalletmanager/default.nix b/pkgs/kde/gear/kwalletmanager/default.nix
index 466d42129ef3..e102f077f8e2 100644
--- a/pkgs/kde/gear/kwalletmanager/default.nix
+++ b/pkgs/kde/gear/kwalletmanager/default.nix
@@ -1,5 +1,11 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kwalletmanager";
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   meta.mainProgram = "kwalletmanager5";
 }
