From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.open-hypergraphs: 0.1.2 -> 0.1.3
Date: Sat, 09 May 2026 19:10:40 +0000
Message-ID: <518479.patch.506d4bbe61c8@nixpkgs.nixlore.dev>
In-Reply-To: <518479@nixpkgs.nixlore.dev>
References: <518479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518479/commits/506d4bbe61c8f6879741003e56f3a2c7a148a768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-hypergraphs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-hypergraphs/default.nix b/pkgs/development/python-modules/open-hypergraphs/default.nix
index 03a336abf818..bb011b4d962b 100644
--- a/pkgs/development/python-modules/open-hypergraphs/default.nix
+++ b/pkgs/development/python-modules/open-hypergraphs/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "open-hypergraphs";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "statusfailed";
     repo = "open-hypergraphs";
     tag = "pypi-${version}";
-    hash = "sha256-ifcQXZDnOvo2XL7WYVFLv2iHWhImUSp3jqAPPYySNjU=";
+    hash = "sha256-sBF/+VENDajLN72UJ6iHekmk11pOqfxeKs8Kqszy6mQ=";
   };
 
   build-system = [
