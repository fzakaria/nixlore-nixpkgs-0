From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunxi-tools: 0-unstable-2026-11-05 -> 0-unstable-2026-11-24
Date: Sun, 29 Nov 2026 17:55:52 +0000
Message-ID: <595151.patch.7b7c4c4f1755@nixpkgs.nixlore.dev>
In-Reply-To: <595151@nixpkgs.nixlore.dev>
References: <595151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595151/commits/7b7c4c4f175571243099cbb5b9b1153f66fe20b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index e8f486d9751d..d0293a762f41 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "34dfa20f8284273085666436e4cac09af19646c8";
-    sha256 = "sha256-HlJ4ApOUnaA8TxDta8Y8qkPCw+cXLJYp4niAPG/a7FA=";
+    rev = "0237931bb3d66de17c441a3c94d0e4b39e1308d1";
+    sha256 = "sha256-RDjdoJD5qkYK0DAURiwGcUQL0jKheAJfUwTKkpO9fgM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
