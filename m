From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvm: 4.0.0-beta.1 -> 4.0.0-beta.2
Date: Mon, 03 Nov 2025 23:14:35 +0000
Message-ID: <458273.patch.9299fba8b8ec@nixpkgs.nixlore.dev>
In-Reply-To: <458273@nixpkgs.nixlore.dev>
References: <458273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458273/commits/9299fba8b8ec076dc4df4ef482cffca5ecd2e57d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 77831eeda270..320a6d0d7522 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -9,13 +9,13 @@
 }:
 
 let
-  version = "4.0.0-beta.1";
+  version = "4.0.0-beta.2";
 
   src = fetchFromGitHub {
     owner = "leoafarias";
     repo = "fvm";
     tag = version;
-    hash = "sha256-O2VU0cXgrm+Xf85e5l31kfnUOCUI9ZuVQCVRUppqCE4=";
+    hash = "sha256-nGpEqct2p4IPPfFglVztIJKnMRjugx2qPE3O2A+O49U=";
   };
 in
 buildDartApplication {
