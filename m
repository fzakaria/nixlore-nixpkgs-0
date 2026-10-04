From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgumath: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:21:43 +0000
Message-ID: <570156.patch.e95edc4244b9@nixpkgs.nixlore.dev>
In-Reply-To: <570156@nixpkgs.nixlore.dev>
References: <570156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570156/commits/e95edc4244b907d260c95e201ce1ea5d08b815ba
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libgumath/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgumath/package.nix b/pkgs/by-name/li/libgumath/package.nix
index 6a3b2f507c26..23848da88706 100644
--- a/pkgs/by-name/li/libgumath/package.nix
+++ b/pkgs/by-name/li/libgumath/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "libgumath";
-  version = "unstable-2019-08-01";
+  version = "0.2.0dev3-unstable-2019-08-01";
 
   src = fetchFromGitHub {
     owner = "xnd-project";
