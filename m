From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.somweb: 1.2.1 -> 1.3.3b7
Date: Sat, 23 Aug 2025 20:23:14 +0000
Message-ID: <436283.patch.ab8eb34c55f8@nixpkgs.nixlore.dev>
In-Reply-To: <436283@nixpkgs.nixlore.dev>
References: <436283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436283/commits/ab8eb34c55f821d3f37bbd44d1f6b61fa47572ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/somweb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/somweb/default.nix b/pkgs/development/python-modules/somweb/default.nix
index 9b9add044ee8..34a994260739 100644
--- a/pkgs/development/python-modules/somweb/default.nix
+++ b/pkgs/development/python-modules/somweb/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "somweb";
-  version = "1.2.1";
+  version = "1.3.3b7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "taarskog";
     repo = "pySOMweb";
     rev = "v${version}";
-    hash = "sha256-cLKEKDCMK7lCtbmj2KbhgJUCZpPnPI5tZvO5L+ey8qI=";
+    hash = "sha256-jdqVf+XauGSr6cTVcQUZt/zNa9LWi71FlmuvFic9790=";
   };
 
   build-system = [ setuptools ];
