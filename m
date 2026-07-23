From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] cosmic-app-library: 1.2.0 -> 1.4.0
Date: Thu, 23 Jul 2026 02:47:33 +0000
Message-ID: <544750.patch.ad3d6eb377e3@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750/commits/ad3d6eb377e3d793de52886580818442713d543f
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-app-library/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
index 7ada235b1263..441eabf85dea 100644
--- a/pkgs/by-name/co/cosmic-app-library/package.nix
+++ b/pkgs/by-name/co/cosmic-app-library/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-app-library";
-  version = "1.2.0";
+  version = "1.4.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-app-library";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-TZncRQer4lXunUwdQ2xDP3DmF5B7UmfhSQvEwVodc98=";
+    hash = "sha256-ol0WH3L7Vh1ao5rQw0svegWna4Yn8qsq4+uwELLPPN0=";
   };
 
-  cargoHash = "sha256-qGx/3w78mgIMqRo1wJA+ULFHWdNW2LKe2Sej4f9KbVs=";
+  cargoHash = "sha256-Lq1Gs1/dcIxfWM4jNIH2qGu94HCC+JKxFdUTb/MDHzg=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
