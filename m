From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-iris: 3.69.3 -> 3.70.0
Date: Fri, 03 Oct 2025 11:26:19 +0000
Message-ID: <448209.patch.92ee1030ad72@nixpkgs.nixlore.dev>
In-Reply-To: <448209@nixpkgs.nixlore.dev>
References: <448209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448209/commits/92ee1030ad725453557796b90f1cc1d41e43428d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 7165c58740a4..7b619f41ae8f 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -7,13 +7,13 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "mopidy-iris";
-  version = "3.69.3";
+  version = "3.70.0";
   pyproject = true;
 
   src = fetchPypi {
+    pname = "mopidy_iris";
     inherit version;
-    pname = "Mopidy-Iris";
-    hash = "sha256-PEAXnapiyxozijR053I7zQYRYLeDOV719L0QbO2r4r4=";
+    hash = "sha256-md/1blTTtjiAAb/jiLE2EfiSlIUwEga8U7OiuKa466k=";
   };
 
   build-system = [
