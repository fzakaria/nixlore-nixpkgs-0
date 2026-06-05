From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] kdePackages.plasma-pa: add `doc` output
Date: Fri, 05 Jun 2026 03:11:08 +0000
Message-ID: <528199.patch.62b5cbf71955@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/62b5cbf719550bff0ea57971fbbc6774ee93ff3b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-pa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-pa/default.nix b/pkgs/kde/plasma/plasma-pa/default.nix
index 8213000dc40e..e81140494124 100644
--- a/pkgs/kde/plasma/plasma-pa/default.nix
+++ b/pkgs/kde/plasma/plasma-pa/default.nix
@@ -7,6 +7,11 @@
 mkKdeDerivation {
   pname = "plasma-pa";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     libcanberra
