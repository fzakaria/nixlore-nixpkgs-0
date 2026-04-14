From: =?utf-8?q?Sadjow_Le=C3=A3o?= <sadjow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.3.8 -> 0.3.9
Date: Tue, 14 Apr 2026 01:52:52 +0000
Message-ID: <509787.patch.0ac5766bf825@nixpkgs.nixlore.dev>
In-Reply-To: <509787@nixpkgs.nixlore.dev>
References: <509787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509787/commits/0ac5766bf8252b828d66ab621205a067abed6b8f
X-GitHub-Login: sadjow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index a469f12b7f8e..40e728c575dc 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.3.8";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0mddrCEGQHFm4zW5nQ7HHFK826XcYSymr9AfVd5P+eg=";
+    hash = "sha256-gfWaJxcT44+yEkZtDSQwKP1oILMUsF4apYeety+XESM=";
   };
 
-  cargoHash = "sha256-YZqIx6P2nkaKaJUW6IPboiHVDlaDvPCpLMlX0swJYyU=";
+  cargoHash = "sha256-dKSsH4IUWLdlthvAmS+MmuAVicCCKefy1D4YleRO0fI=";
 
   nativeBuildInputs = [
     installShellFiles
