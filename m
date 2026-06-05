From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] kdePackages.kgamma: add `doc` output
Date: Fri, 05 Jun 2026 03:10:50 +0000
Message-ID: <528199.patch.1b8849bb2ccb@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/1b8849bb2ccbd4c69ab304c66afd6f6960aec82b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kgamma/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/plasma/kgamma/default.nix b/pkgs/kde/plasma/kgamma/default.nix
index 98aea358d089..ba41c5b406f5 100644
--- a/pkgs/kde/plasma/kgamma/default.nix
+++ b/pkgs/kde/plasma/kgamma/default.nix
@@ -5,5 +5,10 @@
 mkKdeDerivation {
   pname = "kgamma";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraBuildInputs = [ libxxf86vm ];
 }
