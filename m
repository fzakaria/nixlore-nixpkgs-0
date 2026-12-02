From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncpack: 15.3.4 -> 15.3.5
Date: Wed, 02 Dec 2026 19:48:30 +0000
Message-ID: <596777.patch.4ed4b1205006@nixpkgs.nixlore.dev>
In-Reply-To: <596777@nixpkgs.nixlore.dev>
References: <596777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596777/commits/4ed4b1205006d3bd582c60e3839f4ce417928926
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncpack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncpack/package.nix b/pkgs/by-name/sy/syncpack/package.nix
index 6b5a5827892f..d86b665edbc1 100644
--- a/pkgs/by-name/sy/syncpack/package.nix
+++ b/pkgs/by-name/sy/syncpack/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncpack";
-  version = "15.3.4";
+  version = "15.3.5";
 
   src = fetchFromGitHub {
     owner = "JamieMason";
     repo = "syncpack";
     tag = finalAttrs.version;
-    hash = "sha256-uv/iBwtE5g0xBZ6KcsYs3QlekW8ONUjmd1lJ18NMQe4=";
+    hash = "sha256-PZvPIlwFdq+xP/p5dz5IOBgVwR1+Wy8lG8S/USmtG7Q=";
   };
 
-  cargoHash = "sha256-zfMeMqzdpvTmObjoFSh8M9CB0ODdnr2+2AFmqjp/NEM=";
+  cargoHash = "sha256-LqFibThLPVeFIjEqtX5IYyLr75t/cZ4vWyoGtnCch3Y=";
 
   __structuredAttrs = true;
 
