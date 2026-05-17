From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynobo: 1.8.1 -> 1.9.0
Date: Sun, 17 May 2026 20:39:45 +0000
Message-ID: <521368.patch.ab4063cbf5af@nixpkgs.nixlore.dev>
In-Reply-To: <521368@nixpkgs.nixlore.dev>
References: <521368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521368/commits/ab4063cbf5afb20578760032d5d60c4aed8cd213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynobo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynobo/default.nix b/pkgs/development/python-modules/pynobo/default.nix
index e2fbcbaec534..b867954cb530 100644
--- a/pkgs/development/python-modules/pynobo/default.nix
+++ b/pkgs/development/python-modules/pynobo/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pynobo";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "echoromeo";
     repo = "pynobo";
     tag = "v${version}";
-    hash = "sha256-OSgpT9CLkfnv1BLAJApZUs3vMc1WE2eG7ZrinCLy/0U=";
+    hash = "sha256-7saIhGkcRkT+HATpnL+DcIWarZue7UCp1lTyfgzLfl8=";
   };
 
   build-system = [ setuptools ];
