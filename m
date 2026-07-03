From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: add `aarch64-linux` to `meta.platforms`
Date: Fri, 03 Jul 2026 23:57:34 +0000
Message-ID: <538277.patch.7e5a2ce7ad84@nixpkgs.nixlore.dev>
In-Reply-To: <538277@nixpkgs.nixlore.dev>
References: <538277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538277/commits/7e5a2ce7ad845c7e802ddc4291b407b79e9655c3
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 6d8efb1d6395..9581a5122bd7 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -181,6 +181,9 @@ stdenv.mkDerivation (finalAttrs: {
       zhaofengli
       baduhai
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 })
