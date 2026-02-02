From: "Connor Denihan" <188690869+cdenihan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcove: 1.4.1 -> 1.5.1
Date: Mon, 02 Feb 2026 22:03:04 +0000
Message-ID: <486391.patch.6ac3344315f2@nixpkgs.nixlore.dev>
In-Reply-To: <486391@nixpkgs.nixlore.dev>
References: <486391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486391/commits/6ac3344315f205cc969a50a600036e7203639fd7
X-GitHub-Login: cdenihan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
index 2d0ee0dd4561..8a1aa894c21b 100644
--- a/pkgs/by-name/al/alcove/package.nix
+++ b/pkgs/by-name/al/alcove/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alcove";
-  version = "1.4.1";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "https://github.com/henrikruscon/alcove-releases/releases/download/${finalAttrs.version}/Alcove.zip";
-    hash = "sha256-9SYqvJqLC4h4AcK/F86S7H15PiW+tcmaF83ILdc/ejE=";
+    hash = "sha256-MhwtQDuDKP4vLPvOxSe9pY2W//dHplHlu6YvxfswNOg=";
   };
 
   sourceRoot = ".";
