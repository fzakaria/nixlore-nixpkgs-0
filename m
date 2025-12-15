From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapweb: 0.9.2 -> 0.9.3
Date: Mon, 15 Dec 2025 19:03:47 +0000
Message-ID: <471103.patch.06f78986da9c@nixpkgs.nixlore.dev>
In-Reply-To: <471103@nixpkgs.nixlore.dev>
References: <471103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471103/commits/06f78986da9cb8c4e19f25b767e52760bf920bee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapweb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snapweb/package.nix b/pkgs/by-name/sn/snapweb/package.nix
index 197e66bbfad6..8feb6bd8a41f 100644
--- a/pkgs/by-name/sn/snapweb/package.nix
+++ b/pkgs/by-name/sn/snapweb/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "snapweb";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "snapcast";
     repo = "snapweb";
     rev = "v${version}";
-    hash = "sha256-7W7rvJPVcRtXcQt+wWAvrl0DOIh7zEfXZdFDcH23/ls=";
+    hash = "sha256-ngtfmgaC+YioIqBXZ1dkNl3S7JqysdxxKNfi3qhYQAA=";
   };
 
-  npmDepsHash = "sha256-STZ/+vmiUAOZ8+yeaFg+428pZ/iZZXXUeGx6gLmnDQ8=";
+  npmDepsHash = "sha256-bmCXbB0jQmsYLNlx92olYHudTNpKftbxEcFxtJIV9bQ=";
 
   # For 'sharp' dependency, otherwise it will try to build it
   nativeBuildInputs = [ pkg-config ];
