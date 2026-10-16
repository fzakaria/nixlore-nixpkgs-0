From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alexapy: 1.30.0 -> 1.32.0
Date: Fri, 16 Oct 2026 19:42:33 +0000
Message-ID: <574953.patch.f93b696d7e19@nixpkgs.nixlore.dev>
In-Reply-To: <574953@nixpkgs.nixlore.dev>
References: <574953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574953/commits/f93b696d7e19702c6ea0fc82036cf3f976587de0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/keatontaylor/alexapy/-/compare/v1.30.0...v1.32.0

Changelog: https://gitlab.com/keatontaylor/alexapy/-/blob/v1.32.0/CHANGELOG.md
---
 pkgs/development/python-modules/alexapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 8fe060dd34b2..519e127e646b 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alexapy";
-  version = "1.30.0";
+  version = "1.32.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eHsI2LOJQiIC4uFR2H503J85A/LK32dLJ/q8CtGW6l4=";
+    hash = "sha256-bMN3whZdST+i6OWLGMs0rspUivjxn8nZKtJqYmZFVZo=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
