From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunxi-tools: 0-unstable-2026-11-24 -> 0-unstable-2026-12-08
Date: Wed, 09 Dec 2026 16:01:18 +0000
Message-ID: <599896.patch.019ef7fdb917@nixpkgs.nixlore.dev>
In-Reply-To: <599896@nixpkgs.nixlore.dev>
References: <599896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599896/commits/019ef7fdb9170cbc90105dcf6b2cc93ca3f5eb66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunxi-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index d0293a762f41..e5cff42159a4 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "sunxi-tools";
-  version = "0-unstable-2026-11-24";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "linux-sunxi";
     repo = "sunxi-tools";
-    rev = "0237931bb3d66de17c441a3c94d0e4b39e1308d1";
-    sha256 = "sha256-RDjdoJD5qkYK0DAURiwGcUQL0jKheAJfUwTKkpO9fgM=";
+    rev = "114b51c9b0a34b8bbe70edbb4fc0791a28639810";
+    sha256 = "sha256-65lZXmF862BGpnUPVLpwxsFfLKzFyMC99C+RJPi+r7k=";
   };
 
   nativeBuildInputs = [ pkg-config ];
