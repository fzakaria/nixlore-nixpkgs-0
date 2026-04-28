From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_19: 1.19.1 -> 1.19.2
Date: Tue, 28 Apr 2026 20:38:11 +0000
Message-ID: <514539.patch.3dd332a4d2dd@nixpkgs.nixlore.dev>
In-Reply-To: <514539@nixpkgs.nixlore.dev>
References: <514539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514539/commits/3dd332a4d2ddb4b5989a2c11aa0a7ae5a26630d4
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index a009f657643c..a17b87348a23 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -335,8 +335,8 @@ rec {
   };
 
   crystal_1_19 = generic {
-    version = "1.19.1";
-    sha256 = "sha256-vMS2GJb6c6RvflDSS2EWHsERJ0rvzZMVm50gaTXRs4Y=";
+    version = "1.19.2";
+    sha256 = "sha256-+ZOZbcj0SgRoWslMZjjzBIbgNi8TP4GuFYD56yN66A8=";
     binary = binaryCrystal_1_10;
     llvmPackages = llvmPackages_22;
     doCheck = false;
