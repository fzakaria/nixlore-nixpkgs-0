From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloneit: 0-unstable-2024-06-28 -> 1.0.0-unstable-2025-07-22
Date: Thu, 24 Jul 2025 14:39:56 +0000
Message-ID: <428080.patch.3be3dfdee406@nixpkgs.nixlore.dev>
In-Reply-To: <428080@nixpkgs.nixlore.dev>
References: <428080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428080/commits/3be3dfdee406c8d39de582fad36f317de5341120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloneit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloneit/package.nix b/pkgs/by-name/cl/cloneit/package.nix
index 1ff7211bc0fa..7cc71d18c56f 100644
--- a/pkgs/by-name/cl/cloneit/package.nix
+++ b/pkgs/by-name/cl/cloneit/package.nix
@@ -8,13 +8,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cloneit";
-  version = "0-unstable-2024-06-28";
+  version = "1.0.0-unstable-2025-07-22";
 
   src = fetchFromGitHub {
     owner = "alok8bb";
     repo = "cloneit";
-    rev = "6198556e810d964cc5938c446ef42fc21b55fe0b";
-    sha256 = "sha256-RP0/kquAlSwRMeB6cjvS5JB9qfdkT8IKLVxaxrmzJ+0=";
+    rev = "58e9213ba5af457e76a7ea55696eb77f6d0d9025";
+    sha256 = "sha256-rvhUArJR8ipMRIWpzUY9NUBwqj9TWjX6qtBJp/v3p+Q=";
   };
 
   useFetchCargoVendor = true;
