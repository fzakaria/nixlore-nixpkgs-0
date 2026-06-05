From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] kdePackages.kwave: add `doc` output
Date: Fri, 05 Jun 2026 03:11:03 +0000
Message-ID: <528199.patch.8f482df104a9@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/8f482df104a906ff0a9e153444e587ba0c1f6836
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kwave/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/gear/kwave/default.nix b/pkgs/kde/gear/kwave/default.nix
index e7fbff9937ca..bb4e53155f07 100644
--- a/pkgs/kde/gear/kwave/default.nix
+++ b/pkgs/kde/gear/kwave/default.nix
@@ -19,6 +19,11 @@
 mkKdeDerivation {
   pname = "kwave";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     qtmultimedia
