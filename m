From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rmscene: 0.7.0 -> 0.8.0
Date: Wed, 08 Apr 2026 15:07:36 +0000
Message-ID: <507971.patch.66fbf99f3004@nixpkgs.nixlore.dev>
In-Reply-To: <507971@nixpkgs.nixlore.dev>
References: <507971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507971/commits/66fbf99f3004d569fe691918707c172c734f8aa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmscene/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rmscene/default.nix b/pkgs/development/python-modules/rmscene/default.nix
index 131d6d9d58ad..a708e69d9969 100644
--- a/pkgs/development/python-modules/rmscene/default.nix
+++ b/pkgs/development/python-modules/rmscene/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "rmscene";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ricklupton";
     repo = "rmscene";
     tag = "v${version}";
-    hash = "sha256-LaUzWEptzCGir6ZOgyMfP3Uf+jERT+cTb7Wx/eean1I=";
+    hash = "sha256-AejIkrvNIgUoNtDJwqPvMMToa12dnZQDKWvNztOgAvc=";
   };
 
   build-system = [
