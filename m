From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photocollage: 1.4.6 -> 1.5.0
Date: Sat, 23 Aug 2025 23:22:46 +0000
Message-ID: <436311.patch.20fcbbc22ec8@nixpkgs.nixlore.dev>
In-Reply-To: <436311@nixpkgs.nixlore.dev>
References: <436311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436311/commits/20fcbbc22ec82164fd1125f96604104cb476b86c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocollage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
index 1262683c29c4..e3f257a10b90 100644
--- a/pkgs/by-name/ph/photocollage/package.nix
+++ b/pkgs/by-name/ph/photocollage/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "photocollage";
-  version = "1.4.6";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "PhotoCollage";
     rev = "v${version}";
-    hash = "sha256-jDb2mFsok8TNi9+A/FAieqo7YbAUsmrFRBGwdGv71Xg=";
+    hash = "sha256-YEkQ5yVFCBBFg8IL5ExvZIi0moaG/c0LtsIkphuzuog=";
   };
 
   build-system = with python3Packages; [ setuptools ];
