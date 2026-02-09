From: "Luc_Ren" <MAKCNM_0709@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitra: 4.16.1 -> 4.17.0
Date: Mon, 09 Feb 2026 12:21:52 +0000
Message-ID: <488707.patch.22c3a2bb8237@nixpkgs.nixlore.dev>
In-Reply-To: <488707@nixpkgs.nixlore.dev>
References: <488707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488707/commits/22c3a2bb82373defd38060ca5b43151cbdfcb978
X-GitHub-Login: LucRen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index c31ee2cefe5b..0e147c1981dd 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitra";
-  version = "4.16.1";
+  version = "4.17.0";
 
   src = fetchFromCodeberg {
     owner = "silverpill";
     repo = "mitra";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nQhzU3LMEyqa2CciNTX5/+ViMqjmwDt3QrMZnbt/tBU=";
+    hash = "sha256-ysV0r0K+2ivnDg/GuqwK5HWa4/jQtopXqS9g/9wWrOw=";
   };
 
-  cargoHash = "sha256-aWBJ3PDHcqm73P4oOpuSlalT5LxRgSqhuC0f0/sL+lg=";
+  cargoHash = "sha256-RDMLfg+KsvfXDjsCzCn53kebBRN8/6er/LsS/BzoeU0=";
 
   # require running database
   doCheck = false;
