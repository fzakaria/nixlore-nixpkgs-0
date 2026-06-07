From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.update-copyright: add pythonImportsCheck
Date: Sun, 07 Jun 2026 21:12:56 +0000
Message-ID: <529259.patch.5111debba985@nixpkgs.nixlore.dev>
In-Reply-To: <529259@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259/commits/5111debba9857dc3b82fb9b2b9998c04b14f303d
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/update-copyright/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index f01052fe5623..30c126296399 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  pythonImportsCheck = [ "update_copyright" ];
+
   # Has no tests
   doCheck = false;
 
