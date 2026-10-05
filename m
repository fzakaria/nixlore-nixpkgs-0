From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.in-place: 1.0.1 -> 1.0.2
Date: Mon, 05 Oct 2026 02:27:40 +0000
Message-ID: <570357.patch.42f1c08fa400@nixpkgs.nixlore.dev>
In-Reply-To: <570357@nixpkgs.nixlore.dev>
References: <570357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570357/commits/42f1c08fa400322a32a425b9af972fd671af521c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/in-place/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/in-place/default.nix b/pkgs/development/python-modules/in-place/default.nix
index 7e425106d04e..ac2b6f62bee0 100644
--- a/pkgs/development/python-modules/in-place/default.nix
+++ b/pkgs/development/python-modules/in-place/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "in-place";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jwodder";
     repo = "inplace";
     tag = "v${version}";
-    hash = "sha256-PyOSuHHtftEPwL3mTwWYStZNXYX3EhptKfTu0PJjOZ8=";
+    hash = "sha256-oko4yDqkxVWGri315HenqfLjoUqmauO1bSaDh8cBK4s=";
   };
 
   build-system = [ hatchling ];
