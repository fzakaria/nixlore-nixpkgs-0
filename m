From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: 4.0.0-unstable-2026-09-25 -> 4.0.0-unstable-2026-10-02
Date: Wed, 07 Oct 2026 20:46:19 +0000
Message-ID: <571496.patch.6a766cf9af69@nixpkgs.nixlore.dev>
In-Reply-To: <571496@nixpkgs.nixlore.dev>
References: <571496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571496/commits/6a766cf9af69369b3a78553ea7fdd5b11dd9d6bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index fb45becbb8db..6b61b99c9c21 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "4.0.0-unstable-2026-09-25";
+  version = "4.0.0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "bd8cb85bd4bad964fe6918f79665bb40c3a8efef";
-    hash = "sha256-JKGFoq2iZ1xzDGuxZERmDAP57+L75NltsLEc/l9+yd8=";
+    rev = "737e3324305806514d7909874fa1818ae1808232";
+    hash = "sha256-Zogmx2CEqXjlCP4ActsfMAspy9xjlgLcLViWF+4izcA=";
     sparseCheckout = [ "variablefont" ];
   };
 
