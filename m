From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker: 3.20.1 -> 3.21.0
Date: Sun, 29 Nov 2026 18:20:00 +0000
Message-ID: <595162.patch.1341dd4a6d9c@nixpkgs.nixlore.dev>
In-Reply-To: <595162@nixpkgs.nixlore.dev>
References: <595162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595162/commits/1341dd4a6d9ca36df6f00a0cba627e1b7e928da4
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/common.nix    | 8 ++++----
 .../tools/continuous-integration/woodpecker/webui.nix     | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 4800a8e50616..cba453fed012 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,8 +1,8 @@
 { lib, fetchFromGitHub }:
 let
-  version = "3.20.1";
-  vendorHash = "sha256-FUHqdjuOv+ojg686YfQ6YdAdXivYvHOW0iM4h5I4Wdc=";
-  nodeModulesHash = "sha256-x0hwU8hlUMQ1AH9dz0G1sKoXYLSMKI8wNq7hE0CrJ+M=";
+  version = "3.21.0";
+  vendorHash = "sha256-slFdd95GtpKLiJvcYa6aM13jegbA1EZC1K4xQVI1kGQ=";
+  nodeModulesHash = "sha256-WOGTjQZzxa9FL2rf2HLvtfNkMinaDZNcsmz0BlRl1Nk=";
 in
 {
   inherit version vendorHash nodeModulesHash;
@@ -11,7 +11,7 @@ in
     owner = "woodpecker-ci";
     repo = "woodpecker";
     tag = "v${version}";
-    hash = "sha256-vGAgZKz0zWS+xXid2uJUjbLnCB40TTg2KRT3cuWAR6Y=";
+    hash = "sha256-fZIt4NttfWGclNHFFk+Rc2IGSu9gQooycXm8gOxreOM=";
   };
 
   postInstall = ''
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
index e749dde092cc..6650be187166 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     sourceRoot = "${common.src.name}/web";
-    fetcherVersion = 4;
+    fetcherVersion = 5;
     hash = common.nodeModulesHash;
   };
 
