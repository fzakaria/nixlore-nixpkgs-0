From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-kasa: 0.12.0 -> 0.13.0
Date: Sat, 28 Nov 2026 22:24:33 +0000
Message-ID: <594751.patch.761461926030@nixpkgs.nixlore.dev>
In-Reply-To: <594751@nixpkgs.nixlore.dev>
References: <594751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594751/commits/761461926030c5f47138ee9a3a8c1c784755095a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-kasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index 7c68f605b66d..d3471a9a114e 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-kasa";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-kasa";
     repo = "python-kasa";
     tag = finalAttrs.version;
-    hash = "sha256-z984z3Rqh5wZ+Tbum+vOaJjXOL8ljX1g/HkhdlQi4rI=";
+    hash = "sha256-ARoO9UUYTgMBgEUDNTK6xCcwitRbJQWBxzXv9SUswYg=";
   };
 
   build-system = [ hatchling ];
