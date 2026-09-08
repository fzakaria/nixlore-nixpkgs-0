From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gilt-rs: 0.3.6 -> 0.3.7
Date: Tue, 08 Sep 2026 08:36:29 +0000
Message-ID: <561194.patch.bb492347f0c4@nixpkgs.nixlore.dev>
In-Reply-To: <561194@nixpkgs.nixlore.dev>
References: <561194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561194/commits/bb492347f0c417c605460524f51babf479a3dbbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gilt-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gilt-rs/package.nix b/pkgs/by-name/gi/gilt-rs/package.nix
index b113d75cd0df..3d2d5fe4cee7 100644
--- a/pkgs/by-name/gi/gilt-rs/package.nix
+++ b/pkgs/by-name/gi/gilt-rs/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gilt-rs";
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "simonhollingshead";
     repo = "gilt-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rW5uHRqGq8CBl+4eZo/1W0T7km+mRI2oFN0FU30To8Q=";
+    hash = "sha256-kGmHf+knEurVTz7K7MtDkDFWIDs8nIp4CrsBHwnjg6s=";
   };
 
-  cargoHash = "sha256-oVHNBg6umFsPWBVIZEMBc6AB1SFqHMAxwuTa3cIyKjE=";
+  cargoHash = "sha256-4YlfR2ft5D910IKSDx/3PxrwFLln2dqscdVg+OhnSYk=";
 
   __structuredAttrs = true;
 
