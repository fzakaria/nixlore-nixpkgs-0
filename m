From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyspelling: add changelog and mainProgram
Date: Wed, 03 Dec 2025 03:18:23 +0000
Message-ID: <467360.patch.40632a29800f@nixpkgs.nixlore.dev>
In-Reply-To: <467360@nixpkgs.nixlore.dev>
References: <467360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467360/commits/40632a29800f7727aa1ee560cb7b74ee01974010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspelling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyspelling/default.nix b/pkgs/development/python-modules/pyspelling/default.nix
index e4b9b58de5cc..6a689b2d30b3 100644
--- a/pkgs/development/python-modules/pyspelling/default.nix
+++ b/pkgs/development/python-modules/pyspelling/default.nix
@@ -41,9 +41,11 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/facelessuser/pyspelling/blob/${version}/docs/src/markdown/about/changelog.md";
     description = "Spell checker";
     homepage = "https://pypi.org/project/pyspelling";
     license = lib.licenses.mit;
+    mainProgram = "pyspelling";
     maintainers = [ ];
   };
 }
