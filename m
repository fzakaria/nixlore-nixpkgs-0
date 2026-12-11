From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxv: 0.7.3 -> 0.7.5
Date: Fri, 11 Dec 2026 08:03:34 +0000
Message-ID: <600672.patch.a3f34cba1c35@nixpkgs.nixlore.dev>
In-Reply-To: <600672@nixpkgs.nixlore.dev>
References: <600672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600672/commits/a3f34cba1c35e8bc6bad272d1e771e7bf27938a1
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utensils/nxv/compare/v0.7.3...v0.7.5
Changelog: https://github.com/utensils/nxv/blob/v0.7.5/CHANGELOG.md

Assisted-by: Antigravity
---
 pkgs/by-name/nx/nxv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index 642a2ccdb048..55c9b6be4978 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxv";
-  version = "0.7.3";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PJs+qvzLKBa3b5a4ZWGU02BVAqyoZj3+mhphBTSmpS0=";
+    hash = "sha256-+OEklzTw5dCPyk0qFSih2qs18mpqe72RsGN6XfBUTsY=";
   };
 
-  cargoHash = "sha256-2nZpwkaVedkH3dHkaB/QSTthylwMw6S08JhgiZaBX7M=";
+  cargoHash = "sha256-HpK1nyfPsOPD3Bh9Yvrp0p2OlJw9qRin3SQEyFIoSrc=";
 
   nativeBuildInputs = [ pkg-config ];
 
