From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alexapy: 1.32.0 -> 1.33.0
Date: Sun, 25 Oct 2026 09:16:22 +0000
Message-ID: <578705.patch.65834f13691f@nixpkgs.nixlore.dev>
In-Reply-To: <578705@nixpkgs.nixlore.dev>
References: <578705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578705/commits/65834f13691ff233c9ad7b214d4387541a65af6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/keatontaylor/alexapy/-/compare/v1.32.0...v1.33.0

Changelog: https://gitlab.com/keatontaylor/alexapy/-/blob/v1.33.0/CHANGELOG.md
---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 519e127e646b..d7b159f16fd6 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.32.0";
+  version = "1.33.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bMN3whZdST+i6OWLGMs0rspUivjxn8nZKtJqYmZFVZo=";
+    hash = "sha256-urCzX1FawOZo/oWHuzGxsNOCmgBVh+CbjFQ+NpWUfIg=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
