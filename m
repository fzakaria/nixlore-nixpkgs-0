From: "Miguel Landaeta" <miguel@miguel.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensbi: 1.6 -> 1.8.1
Date: Fri, 13 Mar 2026 19:23:11 +0000
Message-ID: <499649.patch.4e4aa69c2258@nixpkgs.nixlore.dev>
In-Reply-To: <499649@nixpkgs.nixlore.dev>
References: <499649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499649/commits/4e4aa69c2258e4acb8b3830264c6176c8a0cea13
X-GitHub-Login: nomadium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/riscv-software-src/opensbi/compare/v1.6...v1.8.1
---
 pkgs/by-name/op/opensbi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensbi/package.nix b/pkgs/by-name/op/opensbi/package.nix
index 19d7538e13cb..ac644c1418b4 100644
--- a/pkgs/by-name/op/opensbi/package.nix
+++ b/pkgs/by-name/op/opensbi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensbi";
-  version = "1.6";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "opensbi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X3j+4hdNDq36O/vFdlnd/QvDVIkXtvFbheFaZwf4GQY=";
+    hash = "sha256-nD22UZfH0rJECHMDwd9ATyLz44cFHqcFH7N6piK8hog=";
   };
 
   postPatch = ''
