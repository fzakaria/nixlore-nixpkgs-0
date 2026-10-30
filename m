From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gilt-rs: 0.3.7 -> 0.4.0
Date: Fri, 30 Oct 2026 09:01:45 +0000
Message-ID: <580873.patch.0a602d3d8088@nixpkgs.nixlore.dev>
In-Reply-To: <580873@nixpkgs.nixlore.dev>
References: <580873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580873/commits/0a602d3d80889831e6a8622f760a550cf229777e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gilt-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gilt-rs/package.nix b/pkgs/by-name/gi/gilt-rs/package.nix
index 3d2d5fe4cee7..a81432497e2b 100644
--- a/pkgs/by-name/gi/gilt-rs/package.nix
+++ b/pkgs/by-name/gi/gilt-rs/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gilt-rs";
-  version = "0.3.7";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "simonhollingshead";
     repo = "gilt-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kGmHf+knEurVTz7K7MtDkDFWIDs8nIp4CrsBHwnjg6s=";
+    hash = "sha256-ulDP/av+WrAiJWs+DJWz3dEtSVeZBAEsJZ4Up0DbYmE=";
   };
 
-  cargoHash = "sha256-4YlfR2ft5D910IKSDx/3PxrwFLln2dqscdVg+OhnSYk=";
+  cargoHash = "sha256-jV4yeYnZW0qnw82PBChwarGxCpk7JzeH4ovPHFdBV7k=";
 
   __structuredAttrs = true;
 
