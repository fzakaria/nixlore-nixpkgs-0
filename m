From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timetagger: 25.06.1 -> 25.12.1
Date: Mon, 08 Dec 2025 15:55:26 +0000
Message-ID: <469022.patch.b9262187965d@nixpkgs.nixlore.dev>
In-Reply-To: <469022@nixpkgs.nixlore.dev>
References: <469022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469022/commits/b9262187965de63a728f3d695212a9f4cbc38872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timetagger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index af3444f39a1d..83e75a5e419d 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "timetagger";
-  version = "25.06.1";
+  version = "25.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger";
     tag = "v${version}";
-    hash = "sha256-fuZj4DoqtgIcRd/u7l0GsWqmuLEgF3BW5gN5wY8FdK0=";
+    hash = "sha256-XuYxle5U5Ui8ITsCgiJjwaRdfHwEa9cF0lAMoXwJamw=";
   };
 
   build-system = [ setuptools ];
