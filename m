From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.63.1 -> 2.64.0
Date: Tue, 09 Sep 2025 13:44:39 +0000
Message-ID: <441469.patch.1b31ef01914d@nixpkgs.nixlore.dev>
In-Reply-To: <441469@nixpkgs.nixlore.dev>
References: <441469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441469/commits/1b31ef01914d26f0b627b0dd12bf3d3bf71e5efb
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index 196231ffb451..d4bab2b732d1 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -10,7 +10,7 @@
   copyDesktopItems,
 }:
 let
-  version = "2.63.1";
+  version = "2.64.0";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-kpTJ7cgS/W0mUtplERiEYJA+FszPILCI+0AVbk6MVAA=";
+    hash = "sha256-8M8fih/yM7KgKM31bE8QXK3XDs+W0yl4XLsHiEtgjVQ=";
   };
 
   desktopItems = [
