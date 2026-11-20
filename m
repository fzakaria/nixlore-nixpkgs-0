From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmi: 2.0.0 -> 2.0.2
Date: Fri, 20 Nov 2026 00:37:17 +0000
Message-ID: <590682.patch.0ba73441851c@nixpkgs.nixlore.dev>
In-Reply-To: <590682@nixpkgs.nixlore.dev>
References: <590682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590682/commits/0ba73441851c7c039dff680fd8dc2b8d8b0ff1cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 953ed0e1bfca..ddcac1e3bc7e 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmi";
-  version = "2.0.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "wasmi-labs";
     repo = "wasmi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oGuw8//jsmeTxwHli7EAy4+W/iB/kSW40DFLjObA4hg=";
+    hash = "sha256-b9Fuh07wRgfo+FYFbbH4y0DYw83ScZlhwUV5c4qkPYw=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-QhSY6VGtpy2s7Dmp+cm65PCkM4zoeJ/ZrjjEGVWLgm4=";
+  cargoHash = "sha256-op4QB2akkeO2MJHo25gPS5ZFYEYzqSAfcPkPrKA653s=";
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
