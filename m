From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scaleway-cli: 2.61.0 -> 2.62.0
Date: Tue, 01 Sep 2026 13:16:23 +0000
Message-ID: <558792.patch.80ec51a5a1c9@nixpkgs.nixlore.dev>
In-Reply-To: <558792@nixpkgs.nixlore.dev>
References: <558792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558792/commits/80ec51a5a1c9325ff65455b1cc306fa4b244810f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scaleway-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
index 29554f92689f..9ebe96972433 100644
--- a/pkgs/by-name/sc/scaleway-cli/package.nix
+++ b/pkgs/by-name/sc/scaleway-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo126Module (finalAttrs: {
   pname = "scaleway-cli";
-  version = "2.61.0";
+  version = "2.62.0";
 
   src = fetchFromGitHub {
     owner = "scaleway";
     repo = "scaleway-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e65O97Rnmt80VriwU6XRp0JiNftaN+4X+o1jXh3skTA=";
+    hash = "sha256-1EKLPGTNmoDKDN/Wjw3i9bOLECWboZtxb0RRniB1PEQ=";
   };
 
-  vendorHash = "sha256-LeIwKTuTNdrFg8zF006JrGW3hzlXHr9o5k6GHKdUNIQ=";
+  vendorHash = "sha256-0hEewera4emTUUqPVEvgHq931Ubcw9GSjgCFTVS3QJo=";
 
   env.CGO_ENABLED = 0;
 
