From: "Anders Bennehag" <anders@bennehag.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prime-server: 0.7.0 -> 0.7.2
Date: Wed, 25 Mar 2026 14:53:03 +0000
Message-ID: <503399.patch.da7baade4610@nixpkgs.nixlore.dev>
In-Reply-To: <503399@nixpkgs.nixlore.dev>
References: <503399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503399/commits/da7baade4610d39ecb9ab0c6ba4707e93bb5ebe9
X-GitHub-Login: purew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 0ec46b18d873..7a4d8b17e7ee 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prime-server";
-  version = "0.7.0";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "kevinkreiser";
     repo = "prime_server";
     tag = finalAttrs.version;
-    sha256 = "0izmmvi3pvidhlrgfpg4ccblrw6fil3ddxg5cfxsz4qbh399x83w";
+    hash = "sha256-4hjRj1uW8oU/0IqS7Od9XTGK/D4r1GkBN1LE7xM46W0=";
     fetchSubmodules = true;
   };
 
