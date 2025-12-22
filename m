From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-archives: 0.5.0 -> 0.5.1
Date: Mon, 22 Dec 2025 02:44:18 +0000
Message-ID: <473145.patch.7b14e85f2979@nixpkgs.nixlore.dev>
In-Reply-To: <473145@nixpkgs.nixlore.dev>
References: <473145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473145/commits/7b14e85f2979a045d0c2ddf54e9fd6f40bb3f658
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86bcec6c084fd351f763e403d8db429739c07c74)
---
 pkgs/by-name/we/web-archives/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/web-archives/package.nix b/pkgs/by-name/we/web-archives/package.nix
index d59c456cc2c9..3809f569baea 100644
--- a/pkgs/by-name/we/web-archives/package.nix
+++ b/pkgs/by-name/we/web-archives/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "web-archives";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "birros";
     repo = "web-archives";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-EYHChI+4tpjRp4KveHTB+5BSLtw0YLp5z2JJmA0xTlM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aP42WiSmpkAw7FtxUftIsHKDztt60xKcL8Zq2iTSRn8=";
   };
 
   web-archive-darkreader = fetchurl {
