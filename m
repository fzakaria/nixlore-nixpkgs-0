From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2ffi: 0-unstable-2024-04-20 -> 0-unstable-2026-01-04
Date: Wed, 07 Jan 2026 05:59:14 +0000
Message-ID: <477641.patch.3e29b7294749@nixpkgs.nixlore.dev>
In-Reply-To: <477641@nixpkgs.nixlore.dev>
References: <477641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477641/commits/3e29b7294749e09b86328dfdb3ae48d487e2157b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c2/c2ffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/c2/c2ffi/package.nix b/pkgs/by-name/c2/c2ffi/package.nix
index 6389832770d0..375ee9b73fe3 100644
--- a/pkgs/by-name/c2/c2ffi/package.nix
+++ b/pkgs/by-name/c2/c2ffi/package.nix
@@ -13,13 +13,13 @@ in
 
 llvmPackages.stdenv.mkDerivation {
   pname = "c2ffi-${c2ffiBranch}";
-  version = "0-unstable-2024-04-20";
+  version = "0-unstable-2026-01-04";
 
   src = fetchFromGitHub {
     owner = "rpav";
     repo = "c2ffi";
-    rev = "0de81efb64acc82c08c5eee4a7108ddcb1b00d86";
-    hash = "sha256-q81Vxq/6h/5jgQ1Leq15klN/8L+UiavlxkARGo2SrJ0=";
+    rev = "d6eba0d91dfd58831e5c3133e868c62892595680";
+    hash = "sha256-9bRHsVdj0VOeJyEE9sdN4xKIRSrB05viAOoxjeqWW2Q=";
   };
 
   passthru.updateScript = unstableGitUpdater {
