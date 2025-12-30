From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python313Packages.python-crfsuite: add changelog to meta
Date: Tue, 30 Dec 2025 00:33:01 +0000
Message-ID: <475186.patch.d162ee61ec7d@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/d162ee61ec7d1a39ad318076cd162917f8b14c52
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-crfsuite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-crfsuite/default.nix b/pkgs/development/python-modules/python-crfsuite/default.nix
index e3531cf8d979..6a7624d74835 100644
--- a/pkgs/development/python-modules/python-crfsuite/default.nix
+++ b/pkgs/development/python-modules/python-crfsuite/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python binding for CRFsuite";
     homepage = "https://github.com/scrapinghub/python-crfsuite";
+    changelog = "https://github.com/scrapinghub/python-crfsuite/blob/${version}/CHANGES.rst";
     license = lib.licenses.mit;
     teams = [ lib.teams.tts ];
   };
