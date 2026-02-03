From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chickenPackages_4.egg2nix: set pname instead of name
Date: Tue, 03 Feb 2026 21:46:38 +0000
Message-ID: <486698.patch.fb01fb642e58@nixpkgs.nixlore.dev>
In-Reply-To: <486698@nixpkgs.nixlore.dev>
References: <486698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486698/commits/fb01fb642e58d6b6b8bde483fecdd0b7730aade3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/4/egg2nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/4/egg2nix.nix b/pkgs/development/compilers/chicken/4/egg2nix.nix
index 2adb096e2099..41c2635ffd21 100644
--- a/pkgs/development/compilers/chicken/4/egg2nix.nix
+++ b/pkgs/development/compilers/chicken/4/egg2nix.nix
@@ -9,7 +9,7 @@
 # the tarball. Is there a nicer way than duplicating code?
 
 eggDerivation rec {
-  name = "egg2nix-${version}";
+  pname = "egg2nix";
   version = "0.5";
 
   src = fetchFromGitHub {
