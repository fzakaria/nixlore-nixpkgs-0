From: "CazSaa" <cazsaaltink@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleway-cli: 2.62.0 -> 2.68.0
Date: Sat, 05 Dec 2026 15:45:41 +0000
Message-ID: <597982.patch.7e8e49866e52@nixpkgs.nixlore.dev>
In-Reply-To: <597982@nixpkgs.nixlore.dev>
References: <597982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597982/commits/7e8e49866e523d0b2633dc14779585dd6d1a7846
X-GitHub-Login: CazSaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaleway-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
index 9ebe96972433..f36918013cec 100644
--- a/pkgs/by-name/sc/scaleway-cli/package.nix
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -2,24 +2,24 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  buildGo126Module,
+  buildGoModule,
   installShellFiles,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "scaleway-cli";
-  version = "2.62.0";
+  version = "2.68.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1EKLPGTNmoDKDN/Wjw3i9bOLECWboZtxb0RRniB1PEQ=";
+    hash = "sha256-iIMpJrv2QtNeAwfUJo8Fpdkr29Uik+w1SkGyJFx2Qfk=";
   };
 
-  vendorHash = "sha256-0hEewera4emTUUqPVEvgHq931Ubcw9GSjgCFTVS3QJo=";
+  vendorHash = "sha256-xa6ToLuizuINn6OUnTGywW6KnnyRFKBlKjRNwguh3Qw=";
 
   env.CGO_ENABLED = 0;
 
