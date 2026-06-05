From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] kdePackages.dolphin: add `doc` output
Date: Fri, 05 Jun 2026 03:10:43 +0000
Message-ID: <528199.patch.d56d2b48ceda@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/d56d2b48ceda4778463b54053fdec4d7b6d0be0a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/dolphin/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index 871b5126da12..b97f507c0193 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -5,6 +5,11 @@
 mkKdeDerivation {
   pname = "dolphin";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraBuildInputs = [ qtmultimedia ];
 
   meta.mainProgram = "dolphin";
