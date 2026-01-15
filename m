From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymongo-search-utils: 0.1.0 -> 0.2.1
Date: Thu, 15 Jan 2026 13:43:34 +0000
Message-ID: <480377.patch.50cd956dd26f@nixpkgs.nixlore.dev>
In-Reply-To: <480377@nixpkgs.nixlore.dev>
References: <480377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480377/commits/50cd956dd26f8088362b5827ce62465091487898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymongo-search-utils/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo-search-utils/default.nix b/pkgs/development/python-modules/pymongo-search-utils/default.nix
index 5702d09294f0..befb10f13705 100644
--- a/pkgs/development/python-modules/pymongo-search-utils/default.nix
+++ b/pkgs/development/python-modules/pymongo-search-utils/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pymongo-search-utils";
-  version = "0.1.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mongodb-labs";
     repo = "pymongo-search-utils";
     tag = version;
-    hash = "sha256-R0GYfVeLc0zfzfEGBil/AHyt20Y0bEo+eQ9wtdNwJL8=";
+    hash = "sha256-nNXJwRtN5AICpI/OdS+ToYbUIfMSL88XiO6Hrh2R8NA=";
   };
 
   build-system = [
