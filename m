From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orocos-kdl: 1.5.3 -> 1.5.4
Date: Tue, 01 Sep 2026 08:23:07 +0000
Message-ID: <558716.patch.6ea44380fddf@nixpkgs.nixlore.dev>
In-Reply-To: <558716@nixpkgs.nixlore.dev>
References: <558716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558716/commits/6ea44380fddf37020dd66b707e62a7fb4796244a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orocos-kdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orocos-kdl/package.nix b/pkgs/by-name/or/orocos-kdl/package.nix
index 97b534072b1f..e91dc8a755c9 100644
--- a/pkgs/by-name/or/orocos-kdl/package.nix
+++ b/pkgs/by-name/or/orocos-kdl/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orocos-kdl";
-  version = "1.5.3";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "orocos";
     repo = "orocos_kinematics_dynamics";
     tag = finalAttrs.version;
-    hash = "sha256-4pPU+6uMMYLGq2V46wmg6lHFVhwFXrEg7PfnWGAI2is=";
+    hash = "sha256-0ImnuCx6IHIGFEmxOiYsC9C0Jgd5zz0UlgcQbxhngI4=";
     fetchSubmodules = true; # Needed to build Python bindings
   };
 
