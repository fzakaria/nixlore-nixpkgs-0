From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.emmiai-noether: fix by relaxing torch
Date: Tue, 09 Jun 2026 07:52:13 +0000
Message-ID: <529800.patch.123135b1c60d@nixpkgs.nixlore.dev>
In-Reply-To: <529800@nixpkgs.nixlore.dev>
References: <529800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529800/commits/123135b1c60dfa5a5e5a437f20e965bbd0c5de48
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emmiai-noether/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
index 0568a24f7acd..e1574d64e324 100644
--- a/pkgs/development/python-modules/emmiai-noether/default.nix
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "numpy"
+    "torch"
   ];
   dependencies = [
     aistore
