From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] kdePackages.kgraphviewer: add `doc` output
Date: Fri, 05 Jun 2026 03:10:51 +0000
Message-ID: <528199.patch.67ee4a2335d1@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/67ee4a2335d184de1adc61aec7d27ede6a0e2ccc
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kgraphviewer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/gear/kgraphviewer/default.nix b/pkgs/kde/gear/kgraphviewer/default.nix
index 560d4685921a..caf89f32dde1 100644
--- a/pkgs/kde/gear/kgraphviewer/default.nix
+++ b/pkgs/kde/gear/kgraphviewer/default.nix
@@ -9,6 +9,11 @@
 mkKdeDerivation {
   pname = "kgraphviewer";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qt5compat
