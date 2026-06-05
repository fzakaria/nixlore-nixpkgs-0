From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] kdePackages.kcharselect: add `doc` output
Date: Fri, 05 Jun 2026 03:10:47 +0000
Message-ID: <528199.patch.a9ee9d68488c@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/a9ee9d68488cee9f56e947aa24571b46ba8424f8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kcharselect/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/gear/kcharselect/default.nix b/pkgs/kde/gear/kcharselect/default.nix
index 3dae9bdfa84b..09342fa66f80 100644
--- a/pkgs/kde/gear/kcharselect/default.nix
+++ b/pkgs/kde/gear/kcharselect/default.nix
@@ -1,5 +1,9 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "kcharselect";
+  outputs = [
+    "out"
+    "doc"
+  ];
   meta.mainProgram = "kcharselect";
 }
