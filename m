From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyroflow: 1.7.0 -> 1.7.1
Date: Sun, 29 Nov 2026 03:25:35 +0000
Message-ID: <594861.patch.79b542478fd9@nixpkgs.nixlore.dev>
In-Reply-To: <594861@nixpkgs.nixlore.dev>
References: <594861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594861/commits/79b542478fd9f759c0aa6747d98ee6d951cedafc
X-GitHub-Login: r-ryantm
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
 
