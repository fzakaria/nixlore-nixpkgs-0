From: "Adam Colwell" <adam@colwell.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] larksuite: init at 7.59.12
Date: Fri, 20 Feb 2026 06:28:39 +0000
Message-ID: <492376.patch.d09afd8cd69c@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376/commits/d09afd8cd69c9f1b27349fa7675b1d533dcdd161
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/larksuite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix
index 96597b322e79..9183767a0595 100644
--- a/pkgs/by-name/la/larksuite/package.nix
+++ b/pkgs/by-name/la/larksuite/package.nix
@@ -70,7 +70,7 @@ let
     };
     aarch64-linux = fetchurl {
       url = "https://lf16-larkversion.larksuitecdn.com/obj/lark-version-sg/2d8485bc/Lark-linux_arm64-7.59.12.deb";
-      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      hash = "sha256-q27De0fseQEj3C9X77Z5s8FUSxXJ7gmPbFy10UaH3Sc=";
     };
   };
 
@@ -254,7 +254,7 @@ stdenv.mkDerivation {
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = builtins.attrNames sources;
-    maintainers = with lib.maintainers; [ adamcolwell ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "lark";
   };
 }
