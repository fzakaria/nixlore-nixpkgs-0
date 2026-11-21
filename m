From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitify: 7.10.0 -> 8.2.0
Date: Sat, 21 Nov 2026 02:37:05 +0000
Message-ID: <591130.patch.813d5c6a0805@nixpkgs.nixlore.dev>
In-Reply-To: <591130@nixpkgs.nixlore.dev>
References: <591130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591130/commits/813d5c6a08056c4702abdc441ffe480c093556e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index 3f3e29af5f89..6984548c21c2 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitify";
-  version = "7.10.0";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "gitify-app";
     repo = "gitify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvh79v4N4LHmfVVjeSEVklF6c/r6MOakliK4OIaxyu8=";
+    hash = "sha256-KzirrOKuJHMVsNCC3J3YKjRE4H7gtSelPrnnzxntLM0=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-1TorCd8NVShDm/dz2RpopwpxslWW05bGwSPvN/PHN3I=";
+    hash = "sha256-ShMuQ4GG0MAhHrk4YhLC2EMziWIKkZaYjuAaajZWURk=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
