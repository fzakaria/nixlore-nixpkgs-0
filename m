From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk-sync: 0.2.0 -> 0.3.1
Date: Sun, 25 Oct 2026 08:31:24 +0000
Message-ID: <578679.patch.f8070570a314@nixpkgs.nixlore.dev>
In-Reply-To: <578679@nixpkgs.nixlore.dev>
References: <578679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578679/commits/f8070570a314a95015d725c74b5f3a88cb05dc07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk-sync/package.nix b/pkgs/by-name/wo/worktrunk-sync/package.nix
index 3d8e5c3973b8..e5050b511da9 100644
--- a/pkgs/by-name/wo/worktrunk-sync/package.nix
+++ b/pkgs/by-name/wo/worktrunk-sync/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk-sync";
-  version = "0.2.0";
+  version = "0.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pablospe";
     repo = "worktrunk-sync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ua9JPlXgO3dg3MkRvM4znwMp36fE1E/EFgZjkSKSrqQ=";
+    hash = "sha256-WrSFpUHLjl6rJa3f0cNxlGC/Im0NZD1/uxeuiZrrqMs=";
   };
 
-  cargoHash = "sha256-RHocExKv2cbpVhD21xU1QxAnkW2WMaQIS0kG9h4pfiM=";
+  cargoHash = "sha256-oYmZl1upgFeUKSHSBX0j+bYQ1cSZGtmGFc/k6a5ruVE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
