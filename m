From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] kdePackages.ark: add `doc` & `man` outputs
Date: Fri, 05 Jun 2026 03:10:42 +0000
Message-ID: <528199.patch.660563873a5a@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/660563873a5a314219c265edc26d7c33b86541dd
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ark/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index 23c77e11ac02..2464b5bc2909 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -6,6 +6,12 @@
 mkKdeDerivation {
   pname = "ark";
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   extraBuildInputs = [
     libarchive
     (libzip.override { withOpenssl = true; })
