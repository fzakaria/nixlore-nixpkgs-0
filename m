From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunxi-tools: 0-unstable-2025-03-29 -> 0-unstable-2026-11-05
Date: Sun, 24 May 2026 18:23:49 +0000
Message-ID: <523710.patch.2c1da48d03e8@nixpkgs.nixlore.dev>
In-Reply-To: <523710@nixpkgs.nixlore.dev>
References: <523710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523710/commits/2c1da48d03e8887155ab0f405d825a06bb01aa3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index e64077ca6391..e8f486d9751d 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "0-unstable-2025-03-29";
+  version = "0-unstable-2026-11-05";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "7540cb235691be94ac5ef0181a73dd929949fc4e";
-    sha256 = "sha256-bPH63+I+YN6Gvm3Q/zd4RGHEbR4cF1QXJ6v1zwzl89w=";
+    rev = "34dfa20f8284273085666436e4cac09af19646c8";
+    sha256 = "sha256-HlJ4ApOUnaA8TxDta8Y8qkPCw+cXLJYp4niAPG/a7FA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
