From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen: 1.16.1 -> 1.17.0
Date: Thu, 30 Apr 2026 12:33:17 +0000
Message-ID: <515046.patch.affe792598bb@nixpkgs.nixlore.dev>
In-Reply-To: <515046@nixpkgs.nixlore.dev>
References: <515046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515046/commits/affe792598bba1da05e6092b8743d937616c5b27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index eb701a89dc89..fee6b631254d 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doxygen";
-  version = "1.16.1";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
     tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-MszJpYdXaC8BYK1lSV1LpJncKN1LrFoyJXZajpz0HIA=";
+    hash = "sha256-c7ZYvogTtdJCx4hFhR0YbtZCIuVrz2VDgmaitRVDenI=";
   };
 
   # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
