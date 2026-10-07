From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trafilatura: 2.3.0 -> 2.3.1
Date: Wed, 07 Oct 2026 10:08:16 +0000
Message-ID: <571257.patch.9dbe37fd8294@nixpkgs.nixlore.dev>
In-Reply-To: <571257@nixpkgs.nixlore.dev>
References: <571257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571257/commits/9dbe37fd8294b6284dd4bd95987f9763e2fceb11
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/trafilatura/compare/v2.3.0...v2.3.1

Changelog: https://github.com/adbar/trafilatura/blob/v2.3.1/HISTORY.md
---
 pkgs/development/python-modules/trafilatura/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 1e571031ccd3..2b3093d1c988 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trafilatura";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "adbar";
     repo = "trafilatura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bf50Q+rJaRy3SoWyInzNWs37slDBfSlWxRddf3eqqLM=";
+    hash = "sha256-VcS0x7lU7bHIyJJm+tQVa8Eypyu5cvXjZ+i3tG/N7z0=";
   };
 
   build-system = [ setuptools ];
