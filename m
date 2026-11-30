From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adpathfinder: 1.2.0 -> 1.2.1
Date: Mon, 30 Nov 2026 20:35:12 +0000
Message-ID: <595783.patch.d7a301b013a9@nixpkgs.nixlore.dev>
In-Reply-To: <595783@nixpkgs.nixlore.dev>
References: <595783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595783/commits/d7a301b013a9ee044b38ba047656ad6b984f80ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adpathfinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adpathfinder/package.nix b/pkgs/by-name/ad/adpathfinder/package.nix
index 97f6d093b074..0053ac795eca 100644
--- a/pkgs/by-name/ad/adpathfinder/package.nix
+++ b/pkgs/by-name/ad/adpathfinder/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "adpathfinder";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "AD-PathFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZMULUs/0zm7iU7nh5E3z1oKHRMmUG6pYsYudNWaL/E=";
+    hash = "sha256-n0lxt3KGgrUXiP/wWLou5HxuLCx+m51gECtqOy43Ssg=";
   };
 
   build-system = with python3Packages; [ setuptools ];
