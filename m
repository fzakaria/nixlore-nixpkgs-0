From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyswitchbot: 3.8.1 -> 3.15.1
Date: Sun, 22 Nov 2026 17:37:47 +0000
Message-ID: <591791.patch.3b8c0bc4206c@nixpkgs.nixlore.dev>
In-Reply-To: <591791@nixpkgs.nixlore.dev>
References: <591791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591791/commits/3b8c0bc4206cb92a86a4250ab142212e5c6d9bdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 756bf7074694..bedf5497eed9 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyswitchbot";
-  version = "3.8.1";
+  version = "3.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sblibs";
     repo = "pySwitchbot";
     tag = finalAttrs.version;
-    hash = "sha256-DjB7vYFwZNfvz0HQRiPBA7et1ohAflBvbDogL3ns8jA=";
+    hash = "sha256-uFz+rZxP7JWnG9Jqj/GyDE0uVIkVPhsmYSS+ryCgagM=";
   };
 
   build-system = [ poetry-core ];
