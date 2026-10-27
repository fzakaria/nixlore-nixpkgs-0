From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xh: 0.26.2 -> 0.26.3
Date: Tue, 27 Oct 2026 20:49:44 +0000
Message-ID: <579787.patch.a72b8bc7585f@nixpkgs.nixlore.dev>
In-Reply-To: <579787@nixpkgs.nixlore.dev>
References: <579787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579787/commits/a72b8bc7585fb9e851feef2f97ffc3fa170a0217
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index bbfc3dd2eb25..7cdd85f2ee9b 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xh";
-  version = "0.26.2";
+  version = "0.26.3";
 
   src = fetchFromGitHub {
     owner = "ducaale";
     repo = "xh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EiwK5/+mAQc8P120E6gQa/6h5t4tijy7PcdF3RYQ10U=";
+    hash = "sha256-dLQEz4Uy/7+wGGqjh0hFAVj1MK+2z6m+k+ZFwqUAbxE=";
   };
 
-  cargoHash = "sha256-fdqHUblEL9YFiYdWkonOWCdYCS9pZ+9uoiBoyK2qWB4=";
+  cargoHash = "sha256-Kavr19KpZSIL6LU9U3Vd+1MY/8rnlglZQp6Rfsu0kR4=";
 
   buildFeatures = lib.optional withNativeTls "native-tls";
 
