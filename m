From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyroflow: 1.6.3 -> 1.7.0
Date: Tue, 17 Nov 2026 11:51:30 +0000
Message-ID: <589482.patch.5653b4eec369@nixpkgs.nixlore.dev>
In-Reply-To: <589482@nixpkgs.nixlore.dev>
References: <589482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589482/commits/5653b4eec3691c1c3b2a701e9d8f02aa3b1d6844
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index d546e27d56f3..9ef401876b36 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -33,16 +33,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gyroflow";
-  version = "1.6.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "gyroflow";
     repo = "gyroflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ncGbM8wIwnyLHp+oArgDnKCCGIeywdH7YGZPgRBLiJM=";
+    hash = "sha256-eZ87AurjMyHlijILbIMvtmMlLy9ufMNxuqigKGerImQ=";
   };
 
-  cargoHash = "sha256-9UamQxrKVMSivhZ/cvRRCliaf3eFeHg5XPPtuaRKrg0=";
+  cargoHash = "sha256-bVX1NzDJfC/j6BWsDSr6gqW0MmOWRN72c9lgwOzvSZw=";
 
   __structuredAttrs = true;
 
