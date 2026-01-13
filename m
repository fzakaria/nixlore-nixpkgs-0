From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sigstore: 4.0.0 -> 4.1.0
Date: Tue, 13 Jan 2026 14:38:43 +0000
Message-ID: <479704.patch.f04a347e9ac8@nixpkgs.nixlore.dev>
In-Reply-To: <479704@nixpkgs.nixlore.dev>
References: <479704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479704/commits/f04a347e9ac885586484438f03396745d5a201b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigstore/sigstore-python/compare/v4.0.0...v4.1.0

Changelog: https://github.com/sigstore/sigstore-python/blob/4.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/sigstore/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index fb2e012e5bd1..b54fa72b51be 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -29,17 +29,18 @@
 
 buildPythonPackage rec {
   pname = "sigstore";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "sigstore-python";
     tag = "v${version}";
-    hash = "sha256-KAHGg2o5t8qfbvLGTzaVoV7AcMkgi3rXxyOQgSASl7A=";
+    hash = "sha256-Wt9ZoMHTiMlbAab9p8/WF38/OiyCaqHPS5R7/fTAfxw=";
   };
 
   pythonRelaxDeps = [
+    "sigstore-models"
     "sigstore-rekor-types"
     "rfc3161-client"
     "cryptography"
