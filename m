From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: 0-unstable-2026-09-14 -> 0-unstable-2026-10-07
Date: Fri, 16 Oct 2026 14:23:14 +0000
Message-ID: <574860.patch.db05bb38481f@nixpkgs.nixlore.dev>
In-Reply-To: <574860@nixpkgs.nixlore.dev>
References: <574860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574860/commits/db05bb38481f6733e805f8786599ff5536c0b40b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e9083f478957918475864af985b63d08d9c4cdf)
---
 pkgs/by-name/de/deploy-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index 0b1d3b22ae8d..3d9fb0e19e98 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "deploy-rs";
-  version = "0-unstable-2026-09-14";
+  version = "0-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "e760371d631165e7d8de5b0dcf148e21ec4c16f0";
-    hash = "sha256-UXFQ7tFiwn8sPz0EV4CBB2PCf/ZiGIHWn/6MXk81Lxs=";
+    rev = "45ba3f8c5cb28396fff71671806e2550b464ac86";
+    hash = "sha256-TQiEqCAQ4bWppfeRGX4O3lwopsgsd2OvcOHTEQRRwEQ=";
   };
 
   cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
