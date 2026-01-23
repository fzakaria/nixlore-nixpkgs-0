From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2.faust2ApplBase: set version and pname
Date: Fri, 23 Jan 2026 09:29:50 +0000
Message-ID: <482979.patch.43308f7090ec@nixpkgs.nixlore.dev>
In-Reply-To: <482979@nixpkgs.nixlore.dev>
References: <482979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482979/commits/43308f7090ec549e2031216d0e8ab302e4474502
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 3eba50a9e712..25a359d0e913 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -175,9 +175,9 @@ let
 
     args
     // {
-      name = "${baseName}-${version}";
+      pname = baseName;
 
-      inherit src;
+      inherit src version;
 
       dontBuild = true;
 
