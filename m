From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] kdePackages.bluedevil: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:11:11 +0000
Message-ID: <528199.patch.da506f0b7bf8@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/da506f0b7bf8216b75fe38d0ba336a3dbcc2ac5e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/bluedevil/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/plasma/bluedevil/default.nix b/pkgs/kde/plasma/bluedevil/default.nix
index 3a6695833654..a6b514e42ff2 100644
--- a/pkgs/kde/plasma/bluedevil/default.nix
+++ b/pkgs/kde/plasma/bluedevil/default.nix
@@ -5,5 +5,10 @@
 mkKdeDerivation {
   pname = "bluedevil";
 
+  outptus = [
+    "out"
+    "doc"
+  ];
+
   extraNativeBuildInputs = [ shared-mime-info ];
 }
