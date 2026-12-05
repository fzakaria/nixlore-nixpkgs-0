From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodbus: 3.16.2 -> 3.16.3
Date: Sat, 05 Dec 2026 12:19:11 +0000
Message-ID: <597911.patch.f2b7e8aacfc8@nixpkgs.nixlore.dev>
In-Reply-To: <597911@nixpkgs.nixlore.dev>
References: <597911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597911/commits/f2b7e8aacfc886c482cd195b74281fe219570707
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index cc8b7cf12eda..76c4e7e44879 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymodbus";
-  version = "3.16.2";
+  version = "3.16.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = "pymodbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m8d4/zlexTPAHpjXmXi5FN5buWMzm+sHoLC4tZ5ro/U=";
+    hash = "sha256-0SP9Dm2Kedm6ozjlqydHGNi1O/DwIOTXk6WQUQcLtzo=";
   };
 
   __darwinAllowLocalNetworking = true;
