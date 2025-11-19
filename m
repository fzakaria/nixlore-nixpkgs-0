From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z88dk: 2.3-unstable-2025-01-08 -> 2.4
Date: Wed, 19 Nov 2025 23:44:19 +0000
Message-ID: <463325.patch.d8e8c0ce3930@nixpkgs.nixlore.dev>
In-Reply-To: <463325@nixpkgs.nixlore.dev>
References: <463325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463325/commits/d8e8c0ce393032dc3381a7e09dcb0ce3c66409af
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z8/z88dk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z8/z88dk/package.nix b/pkgs/by-name/z8/z88dk/package.nix
index 286d102d24a7..a8c80e8f25a3 100644
--- a/pkgs/by-name/z8/z88dk/package.nix
+++ b/pkgs/by-name/z8/z88dk/package.nix
@@ -105,13 +105,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "z88dk";
-  version = "2.3-unstable-2025-01-08";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "z88dk";
     repo = "z88dk";
-    rev = "e223137af42ed0332b11fa6185268246293245c4";
-    hash = "sha256-m0ZEAfKISEqzsh4VNXwRSceBC4uWmIIdi5cw+7lEC9o=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RrPu1UcTyin/aiGrV87PZI8f6dazuojJLalyEaFT/kY=";
     fetchSubmodules = true;
   };
 
