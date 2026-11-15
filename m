From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asphyxia: 0.10.0 -> 0.11.1
Date: Sun, 15 Nov 2026 02:01:37 +0000
Message-ID: <588434.patch.c68927b77972@nixpkgs.nixlore.dev>
In-Reply-To: <588434@nixpkgs.nixlore.dev>
References: <588434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588434/commits/c68927b77972afd62da6344720709b2dd16fc81f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jtprogru/asphyxia/compare/0.10.0...0.11.1

Changelog: https://github.com/jtprogru/asphyxia/releases/tag/0.11.1
---
 pkgs/by-name/as/asphyxia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asphyxia/package.nix b/pkgs/by-name/as/asphyxia/package.nix
index 65615fbd3e1c..365a857c0158 100644
--- a/pkgs/by-name/as/asphyxia/package.nix
+++ b/pkgs/by-name/as/asphyxia/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asphyxia";
-  version = "0.10.0";
+  version = "0.11.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jtprogru";
     repo = "asphyxia";
     tag = finalAttrs.version;
-    hash = "sha256-XjpGhdHYzTCFtQ2W9KD8VY7RSvQPPgbxJD80GIAaKFM=";
+    hash = "sha256-VKxCDvL5y5K0GkV1tGN9SrWlewtoW/CSR4B/cu20Bxg=";
   };
 
-  cargoHash = "sha256-lOH8mrZiauXoI7jYFHQ/klo9enS0aOixk5b6InUED2o=";
+  cargoHash = "sha256-rRzzuVAM0Kf6Fc7tcUzSstT7WMMDIgCRoMNDqjbz1NA=";
 
   nativeBuildInputs = [ pkg-config ];
 
