From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.face: 24.0.0 -> 26.0.0
Date: Sat, 14 Feb 2026 13:12:50 +0000
Message-ID: <490384.patch.6ff4be588653@nixpkgs.nixlore.dev>
In-Reply-To: <490384@nixpkgs.nixlore.dev>
References: <490384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490384/commits/6ff4be588653693885e321aab6264bd7e5d60f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/face/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/face/default.nix b/pkgs/development/python-modules/face/default.nix
index b6594a83bafa..eebc7d4dc045 100644
--- a/pkgs/development/python-modules/face/default.nix
+++ b/pkgs/development/python-modules/face/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "face";
-  version = "24.0.0";
+  version = "26.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YR4poBrFlw8Ad/nFd+dG1IwIJYi0EbM6DdVcTYcpSfY=";
+    hash = "sha256-rhITb/AFLxJIEfUxlnCo2dKbfSyqqr5UKBNpCWfMa8o=";
   };
 
   build-system = [ setuptools ];
