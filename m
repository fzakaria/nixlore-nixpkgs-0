From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] kdePackages.systemsettings: add `doc` output
Date: Fri, 05 Jun 2026 03:11:13 +0000
Message-ID: <528199.patch.9878d12404b4@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/9878d12404b4b0c673084153b7c9489e59ced103
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/systemsettings/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/plasma/systemsettings/default.nix b/pkgs/kde/plasma/systemsettings/default.nix
index c1de17e7322c..17c2addc257f 100644
--- a/pkgs/kde/plasma/systemsettings/default.nix
+++ b/pkgs/kde/plasma/systemsettings/default.nix
@@ -3,5 +3,9 @@
 }:
 mkKdeDerivation {
   pname = "systemsettings";
+  outputs = [
+    "out"
+    "doc"
+  ];
   meta.mainProgram = "systemsettings";
 }
