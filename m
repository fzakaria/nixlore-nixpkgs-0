From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmi: 2.0.4 -> 2.0.5
Date: Thu, 10 Dec 2026 23:24:42 +0000
Message-ID: <600552.patch.02f5f6993171@nixpkgs.nixlore.dev>
In-Reply-To: <600552@nixpkgs.nixlore.dev>
References: <600552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600552/commits/02f5f699317175f01effc8618574d3ae065dff4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 583dfab2770f..7c9afc9b4e7c 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -10,17 +10,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "wasmi";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "wasmi-labs";
     repo = "wasmi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M0WvZ0/tM8qIfQ22l2p+uTyjL64a2NDDcg6w62+rlLg=";
+    hash = "sha256-a+75e/mWp9ZWvnyDnimbuj2RnNwZKcpLPCQE4WCh3Ec=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-xuprvTCsbsbalEAw9rMUUli6D+kg2idYb6cRjyiEzjs=";
+  cargoHash = "sha256-Uj5l0zNvsVho/04BBVcokQK8MirD8Rf2ZoT7cyY/B0c=";
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
