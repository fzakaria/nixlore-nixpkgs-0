From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inconsolata-lgc: 3.420 -> 4.000
Date: Tue, 24 Nov 2026 17:04:18 +0000
Message-ID: <592644.patch.caafe8547a11@nixpkgs.nixlore.dev>
In-Reply-To: <592644@nixpkgs.nixlore.dev>
References: <592644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592644/commits/caafe8547a114ba7d41bd0553f984cda4cbff438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index bd1561449e33..522b7ea1624f 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "inconsolata-lgc";
-  version = "3.420";
+  version = "4.000";
 
   src = fetchzip {
     url = "https://github.com/MihailJP/Inconsolata-LGC/releases/download/v${finalAttrs.version}/InconsolataLGC-FullTTF-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2Y05H+hoGAcTPFiFHTntvjAF5vVwe3QRr/3cfjjdAlc=";
+    hash = "sha256-BX7I/d4qrVtWhRQg+0d+hndXbYqoKKgrCJFNuraWVGc=";
   };
 
   nativeBuildInputs = [ installFonts ];
