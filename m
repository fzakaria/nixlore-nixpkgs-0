From: "BENDI" <dev@bendipowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.calindori: add missing Qt dep
Date: Mon, 17 Aug 2026 13:04:26 +0000
Message-ID: <553652.patch.76754e022849@nixpkgs.nixlore.dev>
In-Reply-To: <553652@nixpkgs.nixlore.dev>
References: <553652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553652/commits/76754e022849bb054b3ea7142a14b78022c195df
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/calindori/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/calindori/default.nix b/pkgs/kde/gear/calindori/default.nix
index 565ffe6d5865..02c4f9186d16 100644
--- a/pkgs/kde/gear/calindori/default.nix
+++ b/pkgs/kde/gear/calindori/default.nix
@@ -1,9 +1,13 @@
 {
   mkKdeDerivation,
   qtsvg,
+  kirigami-addons,
 }:
 mkKdeDerivation {
   pname = "calindori";
 
-  extraBuildInputs = [ qtsvg ];
+  extraBuildInputs = [
+    qtsvg
+    kirigami-addons
+  ];
 }
