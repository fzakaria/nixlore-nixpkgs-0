From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmi-reference-fmus: 0.0.41 -> 0.0.42
Date: Fri, 23 Oct 2026 14:49:26 +0000
Message-ID: <577907.patch.00ce8acabb92@nixpkgs.nixlore.dev>
In-Reply-To: <577907@nixpkgs.nixlore.dev>
References: <577907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577907/commits/00ce8acabb92d0b80be57902e38a49e5c59a5412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmi-reference-fmus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fm/fmi-reference-fmus/package.nix b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
index e23d33330e52..94b82f89346f 100644
--- a/pkgs/by-name/fm/fmi-reference-fmus/package.nix
+++ b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
@@ -15,12 +15,12 @@ assert lib.asserts.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reference-fmus";
-  version = "0.0.41";
+  version = "0.0.42";
   src = fetchFromGitHub {
     owner = "modelica";
     repo = "reference-fmus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RI57hQqoWtOwUEDfEzPk8sZZ2imiDhbKZj4FHdvOvNY=";
+    hash = "sha256-lJODxTu346n4/BE1EYJr4vzCnAcqpEZlfHA2LZb/Lm8=";
   };
 
   nativeBuildInputs = [ cmake ];
