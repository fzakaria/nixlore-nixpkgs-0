From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knope: 0.23.2 -> 0.24.0
Date: Sun, 15 Nov 2026 18:28:55 +0000
Message-ID: <588693.patch.a1f81238ba66@nixpkgs.nixlore.dev>
In-Reply-To: <588693@nixpkgs.nixlore.dev>
References: <588693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588693/commits/a1f81238ba66dc2fe7a9888a4df85d5abf749c1a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/knope-dev/knope/blob/knope/v0.24.0/CHANGELOG.md
---
 pkgs/by-name/kn/knope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
index 60cb98658b8c..7bd43981a217 100644
--- a/pkgs/by-name/kn/knope/package.nix
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "knope";
-  version = "0.23.2";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "knope-dev";
     repo = "knope";
     tag = "knope/v${finalAttrs.version}";
-    hash = "sha256-p23cTJkMBTnOftbgucAfHOnWjI+FhxWGDJqrR/3CcSY=";
+    hash = "sha256-ja3B6hYPbliFEqP1k/BCZ3SO6RgptINR4zVwgW4mja8=";
   };
 
-  cargoHash = "sha256-y2Z3HVrz0aWphozTNmbzGztK8NpkeDHjN+I4q9cKHOc=";
+  cargoHash = "sha256-q7390YKsEQ5TgOTpiq45czFtpCDyh+H3y8kfOTnKEFI=";
 
   nativeBuildInputs = [ pkg-config ];
 
