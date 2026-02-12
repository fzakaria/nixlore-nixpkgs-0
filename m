From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cffconvert: 2.0.0-unstable-2024-02-12 -> 2.0.0-unstable-2024-04-19
Date: Thu, 12 Feb 2026 01:52:25 +0000
Message-ID: <489613.patch.7d5a31a4fda2@nixpkgs.nixlore.dev>
In-Reply-To: <489613@nixpkgs.nixlore.dev>
References: <489613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489613/commits/7d5a31a4fda25665661b2de395c2b647af1c48cd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffconvert/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cffconvert/default.nix b/pkgs/development/python-modules/cffconvert/default.nix
index 758bf9bc7793..ec60a89ec0b2 100644
--- a/pkgs/development/python-modules/cffconvert/default.nix
+++ b/pkgs/development/python-modules/cffconvert/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "cffconvert";
-  version = "2.0.0-unstable-2024-02-12";
+  version = "2.0.0-unstable-2024-04-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "citation-file-format";
     repo = "cffconvert";
-    rev = "5295f87c0e261da61a7b919fc754e3a77edd98a7";
-    hash = "sha256-/2qhWVNylrqPSf1KmuZQahzq+YH860cohVSfJsDm1BE=";
+    rev = "b6045d78aac9e02b039703b030588d54d53262ac";
+    hash = "sha256-zgH9q/Jj/AFoTqi9GJQognngIKtzPvYSWJWVsBdL6xg=";
   };
 
   build-system = [ setuptools ];
