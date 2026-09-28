From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zathuraPkgs.zathura_pdf_mupdf: 2026.05.10 -> 2026.07.18
Date: Mon, 28 Sep 2026 21:17:37 +0000
Message-ID: <568026.patch.0e061686b75d@nixpkgs.nixlore.dev>
In-Reply-To: <568026@nixpkgs.nixlore.dev>
References: <568026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568026/commits/0e061686b75dae1db7b0887a13b9aac5c87dbc12
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/pdf-mupdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
index 8c9c186aab04..65349557e33f 100644
--- a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
+++ b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
@@ -24,14 +24,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2026.05.10";
+  version = "2026.07.18";
   pname = "zathura-pdf-mupdf";
 
   src = fetchFromGitHub {
     owner = "pwmt";
     repo = "zathura-pdf-mupdf";
     tag = finalAttrs.version;
-    hash = "sha256-aHXTxmhFZrl701PhJ+jdSrWcHHt9obO24I2AInOem2I=";
+    hash = "sha256-zHqs+7Pu6ps4+PV/3rW1FETQVcat2QlPpUvwQXPHgV8=";
   };
 
   nativeBuildInputs = [
