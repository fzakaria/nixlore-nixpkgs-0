From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-arango: 8.3.7 -> 8.3.8
Date: Sat, 05 Dec 2026 05:56:45 +0000
Message-ID: <597813.patch.5940b151666a@nixpkgs.nixlore.dev>
In-Reply-To: <597813@nixpkgs.nixlore.dev>
References: <597813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597813/commits/5940b151666a2ef9090b96dd7f09c764133d8c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-arango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
index 64b49b42f3d6..3a124bb08d3d 100644
--- a/pkgs/development/python-modules/python-arango/default.nix
+++ b/pkgs/development/python-modules/python-arango/default.nix
@@ -31,14 +31,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "python-arango";
-  version = "8.3.7";
+  version = "8.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arangodb";
     repo = "python-arango";
     tag = finalAttrs.version;
-    hash = "sha256-NW4z5ozA6MbKzbMcNb8dK/7vSmJTrJZlIE7sMg59nrU=";
+    hash = "sha256-u7ob1h1PD+vLWbMU9MoUAUvCgR+mDmPwLAD1EZolJ50=";
   };
 
   build-system = [
