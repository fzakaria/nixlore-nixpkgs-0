From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] kdePackages.korganizer: add `doc` output
Date: Fri, 05 Jun 2026 03:10:59 +0000
Message-ID: <528199.patch.8b58c39f1fc5@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/8b58c39f1fc5cb6a56a2b39f957628006b945ec2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/korganizer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/gear/korganizer/default.nix b/pkgs/kde/gear/korganizer/default.nix
index 17331248185f..db1aca386966 100644
--- a/pkgs/kde/gear/korganizer/default.nix
+++ b/pkgs/kde/gear/korganizer/default.nix
@@ -5,6 +5,11 @@
 mkKdeDerivation {
   pname = "korganizer";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraBuildInputs = [ qttools ];
   meta.mainProgram = "korganizer";
 }
