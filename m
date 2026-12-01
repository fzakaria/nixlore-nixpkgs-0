From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/87] gyroflow: 1.7.0 -> 1.7.1
Date: Tue, 01 Dec 2026 15:28:29 +0000
Message-ID: <596149.patch.79b542478fd9@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/79b542478fd9f759c0aa6747d98ee6d951cedafc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 9ef401876b36..d24266d40c2d 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -33,16 +33,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gyroflow";
-  version = "1.7.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "gyroflow";
     repo = "gyroflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZ87AurjMyHlijILbIMvtmMlLy9ufMNxuqigKGerImQ=";
+    hash = "sha256-Mt/u2GjOA8LznoctpfuasaHGvTW0qrmPRsyqzsQwyU4=";
   };
 
-  cargoHash = "sha256-bVX1NzDJfC/j6BWsDSr6gqW0MmOWRN72c9lgwOzvSZw=";
+  cargoHash = "sha256-PV7JkzhbGqYF8fU1++LZfK1id4E4k5CWGoWRwBL3LGA=";
 
   __structuredAttrs = true;
 
