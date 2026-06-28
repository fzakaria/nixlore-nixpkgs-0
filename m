From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] liblsl: 1.17.5 -> 1.17.7-unstable-2026-06-17
Date: Sun, 28 Jun 2026 07:14:04 +0000
Message-ID: <536218.patch.9260d4a29f3b@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/9260d4a29f3bb1518c02ec0f7cb2b2d70f43991a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 75035e5fe257..8f9cbd804192 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblsl";
-  version = "1.17.5";
+  version = "1.17.7-unstable-2026-06-17";
 
   src = fetchFromGitHub {
     owner = "sccn";
     repo = "liblsl";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Xu/Bdv+aA+XG/fPBNDPcHELem17vaV86e6F8zfVI//o=";
+    rev = "e651023ca67996a05a028fd88a28603297120294";
+    hash = "sha256-hYG+sWnvY6NcapT3d+Kdf5nAXUBoDbiJRTGs/3sJV2k=";
   };
 
   __structuredAttrs = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LSL_UNIXFOLDERS" true)
     (lib.cmakeBool "LSL_FRAMEWORK" false)
     (lib.cmakeBool "LSL_BUNDLED_BOOST" false)
-    (lib.cmakeBool "LSL_BUNDLED_PUGIXML" false)
+    (lib.cmakeBool "LSL_FETCH_PUGIXML" false)
     (lib.cmakeBool "LSL_BUILD_STATIC" stdenv.targetPlatform.isStatic)
   ];
 
