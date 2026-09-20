From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrsync: 0.3 -> 0.3.1
Date: Sun, 20 Sep 2026 12:11:00 +0000
Message-ID: <565222.patch.0bcd6bb1da8d@nixpkgs.nixlore.dev>
In-Reply-To: <565222@nixpkgs.nixlore.dev>
References: <565222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565222/commits/0bcd6bb1da8d2682559e5106ffaf27dd1e0fa8f1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrsync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btrsync/default.nix b/pkgs/development/python-modules/btrsync/default.nix
index 4662f578f343..d671a8502b37 100644
--- a/pkgs/development/python-modules/btrsync/default.nix
+++ b/pkgs/development/python-modules/btrsync/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "btrsync";
-  version = "0.3";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreittr";
     repo = "btrsync";
     tag = "v${version}";
-    hash = "sha256-1LpHO70Yli9VG1UeqPZWM2qUMUbSbdgNP/r7FhUY/h4=";
+    hash = "sha256-FTN2YOGoaGwUww6HWuZbZdrERdDSPAgIzGrTfHL/9NU=";
   };
 
   build-system = [ setuptools ];
