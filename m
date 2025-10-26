From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.antlr4-python3-runtime: add sarahec as maintainer
Date: Sun, 26 Oct 2025 20:07:03 +0000
Message-ID: <455993.patch.cae5e7645a94@nixpkgs.nixlore.dev>
In-Reply-To: <455993@nixpkgs.nixlore.dev>
References: <455993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455993/commits/cae5e7645a94dd0052e82c0d4cc745a30c3c026c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/antlr4-python3-runtime/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
index 2c446ac30517..3419557f3cad 100644
--- a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
+++ b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     mainProgram = "pygrun";
     homepage = "https://www.antlr.org/";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ sarahec ];
   };
 }
