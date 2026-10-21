From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geonkick: 3.7.0 -> 3.9.0
Date: Wed, 21 Oct 2026 12:58:23 +0000
Message-ID: <576822.patch.36b7fccab61a@nixpkgs.nixlore.dev>
In-Reply-To: <576822@nixpkgs.nixlore.dev>
References: <576822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576822/commits/36b7fccab61a18cd530abf7dce18d84c1be9c4d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geonkick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geonkick/package.nix b/pkgs/by-name/ge/geonkick/package.nix
index 5b3460b94508..a7a154ca1891 100644
--- a/pkgs/by-name/ge/geonkick/package.nix
+++ b/pkgs/by-name/ge/geonkick/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geonkick";
-  version = "3.7.0";
+  version = "3.9.0";
 
   src = fetchFromGitLab {
     owner = "Geonkick-Synthesizer";
     repo = "geonkick";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8FfgtqFfiO1CKp2t0uXbXEtH6C1bx1EJWagjCfDwIwY=";
+    hash = "sha256-ihTj17r1hIWBT5yyOHycXYefaYdDs8jN5rTF0iy88GE=";
   };
 
   nativeBuildInputs = [
