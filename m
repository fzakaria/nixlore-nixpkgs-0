From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corto: 0-unstable-2024-04-05 -> 2025.07-unstable-2025-09-22
Date: Sun, 12 Oct 2025 09:11:57 +0000
Message-ID: <451280.patch.c5cc6500b07d@nixpkgs.nixlore.dev>
In-Reply-To: <451280@nixpkgs.nixlore.dev>
References: <451280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451280/commits/c5cc6500b07d284225ea98d7e44ecf8642673ba2
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/corto/package.nix b/pkgs/by-name/co/corto/package.nix
index acf0517e0c10..542c5c0ec1a0 100644
--- a/pkgs/by-name/co/corto/package.nix
+++ b/pkgs/by-name/co/corto/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "corto";
-  version = "0-unstable-2024-04-05";
+  version = "2025.07-unstable-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "cnr-isti-vclab";
     repo = "corto";
-    rev = "d880519c490c88a39d12c31a914b6a687a7019c3";
-    hash = "sha256-0OUijrf+0ZNv3oYko2r8Kp9zgtg8b9RPL7DXHf15Ryc=";
+    rev = "c0c80fe9357cd4f5c3428a2fe73361a6e9ea40c3";
+    hash = "sha256-ZI0Dji8pcBqRfs70a/opnYAlrnJ2wN46m2WshWvzLvA=";
   };
 
   nativeBuildInputs = [ cmake ];
