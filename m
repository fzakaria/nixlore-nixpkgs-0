From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegli: 0-unstable-2026-04-13 -> 0-unstable-2026-04-30
Date: Mon, 04 May 2026 11:25:19 +0000
Message-ID: <516465.patch.e01211355f6e@nixpkgs.nixlore.dev>
In-Reply-To: <516465@nixpkgs.nixlore.dev>
References: <516465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516465/commits/e01211355f6e89c2dcc754b603b03d33fd3b6afa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
index 33458a90c655..68ed1766c073 100644
--- a/pkgs/by-name/jp/jpegli/package.nix
+++ b/pkgs/by-name/jp/jpegli/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation {
   pname = "jpegli";
-  version = "0-unstable-2026-04-13";
+  version = "0-unstable-2026-04-30";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "jpegli";
-    rev = "0b846bb0e309b70cf56f64986c4d711c39bfcb49";
-    hash = "sha256-TFf2DYOGpHnmVRl+vXLP+W0agIQ8SNsV63ryvqV/SdI=";
+    rev = "7a57896e68a8ab861ded9857b2d3a402868d3d9e";
+    hash = "sha256-lnmLS4ueQhPLUfIY0G+FhqsHpn9aFDDtHVQg6+TIkbQ=";
     fetchSubmodules = true;
   };
 
