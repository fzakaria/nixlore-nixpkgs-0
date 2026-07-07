From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clashtui: 0.2.3 -> 0.3.1, adopt
Date: Tue, 07 Jul 2026 15:03:15 +0000
Message-ID: <539301.patch.f2c9feeff7de@nixpkgs.nixlore.dev>
In-Reply-To: <539301@nixpkgs.nixlore.dev>
References: <539301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539301/commits/f2c9feeff7debac35365786b588031f3e9d44046
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashtui/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
index 6b5c9d8d72d3..72f331d38817 100644
--- a/pkgs/by-name/cl/clashtui/package.nix
+++ b/pkgs/by-name/cl/clashtui/package.nix
@@ -8,18 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clashtui";
-  version = "0.2.3";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "JohanChane";
     repo = "clashtui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2iQVYZrqo55EO0ZGn6ktP/3Py5v+LiVgrSYTtaxYXyQ=";
+    hash = "sha256-roP252d0lO7eN2KCHiuPPI5o8QqtPWJvmeex8sAmKww=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/clashtui";
-
-  cargoHash = "sha256-8oDnumyn0Ry1AIWNLO2+1HSPsxkVLRLItgEVEXqSRFI=";
+  cargoHash = "sha256-7y31iZoSJ98XDiC+Akahgfp/lI5haaek6UpFtaCtGW8=";
 
   cargoBuildFlags = [ "--all-features" ];
 
@@ -43,6 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "clashtui";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ VZstless ];
   };
 })
