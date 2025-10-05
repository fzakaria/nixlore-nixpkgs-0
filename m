From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlementine: 1.2.2 -> 1.3.0
Date: Sun, 05 Oct 2025 13:17:09 +0000
Message-ID: <448848.patch.3193a4d3f63e@nixpkgs.nixlore.dev>
In-Reply-To: <448848@nixpkgs.nixlore.dev>
References: <448848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448848/commits/3193a4d3f63e80e2db1f16d1103e4f926d1c09bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlementine/package.nix b/pkgs/by-name/ql/qlementine/package.nix
index b2ab5b9e70de..f6981e33731c 100644
--- a/pkgs/by-name/ql/qlementine/package.nix
+++ b/pkgs/by-name/ql/qlementine/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlementine";
-  version = "1.2.2";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "oclero";
     repo = "qlementine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-icImLN04Ux+pqWaBTNruCkZC+735vzMz8tzssyCncjI=";
+    hash = "sha256-emP/ln69xdmoRDTKfSCTuv/H7HE4H6Mp7HPjvxjpphw=";
   };
 
   nativeBuildInputs = [ cmake ];
