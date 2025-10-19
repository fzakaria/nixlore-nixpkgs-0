From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orocos-kdl: nit, move a comment to a better place
Date: Sun, 19 Oct 2025 00:57:46 +0000
Message-ID: <453384.patch.b8ba0d99b69e@nixpkgs.nixlore.dev>
In-Reply-To: <453384@nixpkgs.nixlore.dev>
References: <453384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453384/commits/b8ba0d99b69e49eab921507b1023de6cc0dc3f9d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orocos-kdl/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orocos-kdl/package.nix b/pkgs/by-name/or/orocos-kdl/package.nix
index 1353be09928f..0e3d40810d9e 100644
--- a/pkgs/by-name/or/orocos-kdl/package.nix
+++ b/pkgs/by-name/or/orocos-kdl/package.nix
@@ -14,9 +14,8 @@ stdenv.mkDerivation rec {
     owner = "orocos";
     repo = "orocos_kinematics_dynamics";
     tag = "${version}";
-    # Needed to build Python bindings
     hash = "sha256-4pPU+6uMMYLGq2V46wmg6lHFVhwFXrEg7PfnWGAI2is=";
-    fetchSubmodules = true;
+    fetchSubmodules = true; # Needed to build Python bindings
   };
 
   sourceRoot = "${src.name}/orocos_kdl";
