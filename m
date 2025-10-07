From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] su-exec: 0.2 -> 0.3
Date: Tue, 07 Oct 2025 18:57:39 +0000
Message-ID: <449611.patch.03d53ec81c0b@nixpkgs.nixlore.dev>
In-Reply-To: <449611@nixpkgs.nixlore.dev>
References: <449611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449611/commits/03d53ec81c0ba577789061bf186870af6e035f5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/su-exec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/su-exec/package.nix b/pkgs/by-name/su/su-exec/package.nix
index d8c7a2821b67..c020b12cfe3f 100644
--- a/pkgs/by-name/su/su-exec/package.nix
+++ b/pkgs/by-name/su/su-exec/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "su-exec";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitHub {
     owner = "ncopa";
     repo = "su-exec";
     rev = "v${version}";
-    hash = "sha256-eymE9r9Rm/u4El5wXHbkAh7ma5goWV0EdJIhsq+leIs=";
+    hash = "sha256-VUaparvPZhVOtAVPULIDQmpLUypl9aYYZlZrIIxuoTI=";
   };
 
   installPhase = ''
