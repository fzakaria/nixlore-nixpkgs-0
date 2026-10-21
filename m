From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.publicsuffixlist: 1.1.0.20261017 -> 1.1.0.20261018
Date: Wed, 21 Oct 2026 06:53:00 +0000
Message-ID: <576708.patch.93db5d83be2a@nixpkgs.nixlore.dev>
In-Reply-To: <576708@nixpkgs.nixlore.dev>
References: <576708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576708/commits/93db5d83be2ae975efa1ba84211b1487cf3d793b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.0.20261018-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 8343165bbd2f..3d825d26c08f 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.0.20261017";
+  version = "1.1.0.20261018";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-6x5YlmcbENV7PBTPTki+WpySCHm16RwjSo4VjAcwUEs=";
+    hash = "sha256-h4YbnZry8DXmitH9lfn/HK+SyMIYfKnPXH2HhdsPIhs=";
   };
 
   postPatch = ''
