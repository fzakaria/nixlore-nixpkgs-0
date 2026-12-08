From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvt: 0.4.0 -> 0.4.1
Date: Tue, 08 Dec 2026 16:12:58 +0000
Message-ID: <599466.patch.88421c95faad@nixpkgs.nixlore.dev>
In-Reply-To: <599466@nixpkgs.nixlore.dev>
References: <599466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599466/commits/88421c95faad14f774f09346acbc910d9c7667d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/hvt/compare/0.4.0...0.4.1

Changelog: https://github.com/affolter-engineering/hvt/releases/tag/0.4.1
---
 pkgs/by-name/hv/hvt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hv/hvt/package.nix b/pkgs/by-name/hv/hvt/package.nix
index 8ee7ddc55326..95bb4eccea38 100644
--- a/pkgs/by-name/hv/hvt/package.nix
+++ b/pkgs/by-name/hv/hvt/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hvt";
-  version = "0.4.0";
+  version = "0.4.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "hvt";
     tag = finalAttrs.version;
-    hash = "sha256-1WV/ioc6ZpatKFH16BA2uBCo1S8UhLC0l8I/d3EutB4=";
+    hash = "sha256-MMy7EGjMz8m4/fRyS3IU/FQX6QaBR7XA1k8bl9okYoM=";
   };
 
-  cargoHash = "sha256-7omC/Z17n5v/Bt4LTj3RfjZAptRS6majaoRGyJ4Fw08=";
+  cargoHash = "sha256-Dvsv8cCvtX8wLATIOZZCkEQ/imHPxyS8PVz52mn62/8=";
 
   nativeBuildInputs = [ pkg-config ];
 
