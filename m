From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stdlibs: 2025.10.28 -> 2026.2.26
Date: Fri, 27 Feb 2026 09:38:52 +0000
Message-ID: <494660.patch.83037b96d9ac@nixpkgs.nixlore.dev>
In-Reply-To: <494660@nixpkgs.nixlore.dev>
References: <494660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494660/commits/83037b96d9ac212d3661acf48937cb7bc3a4ed30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stdlibs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stdlibs/default.nix b/pkgs/development/python-modules/stdlibs/default.nix
index a5bdc9309e8c..a8f7f1b607fd 100644
--- a/pkgs/development/python-modules/stdlibs/default.nix
+++ b/pkgs/development/python-modules/stdlibs/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "stdlibs";
-  version = "2025.10.28";
+  version = "2026.2.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omnilib";
     repo = "stdlibs";
     tag = "v${version}";
-    hash = "sha256-1xdwYwkQqkPsa5yjrTUM0HxRVLJ+ZQvYwFpjIlW7jaY=";
+    hash = "sha256-5Brb214tglEEjsJXOvEhlaJgSYCUpOGPbHkmI9AWPoM=";
   };
 
   build-system = [ flit-core ];
