From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] kdePackages.kmenuedit: add `doc` output
Date: Fri, 05 Jun 2026 03:10:57 +0000
Message-ID: <528199.patch.46bb841b2ea8@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/46bb841b2ea8312083d7997f543b994561141116
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kmenuedit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/plasma/kmenuedit/default.nix b/pkgs/kde/plasma/kmenuedit/default.nix
index 85e56a3de6d9..1456e7b3d103 100644
--- a/pkgs/kde/plasma/kmenuedit/default.nix
+++ b/pkgs/kde/plasma/kmenuedit/default.nix
@@ -1,5 +1,9 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kmenuedit";
+  outptus = [
+    "out"
+    "doc"
+  ];
   meta.mainProgram = "kmenuedit";
 }
