From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanlab: 2.8.0 -> 2.9.0
Date: Wed, 14 Jan 2026 00:04:19 +0000
Message-ID: <479874.patch.45c0a651beef@nixpkgs.nixlore.dev>
In-Reply-To: <479874@nixpkgs.nixlore.dev>
References: <479874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479874/commits/45c0a651beef7217c28128bda6d4687eb5ec44ba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cleanlab/cleanlab/compare/v2.8.0...v2.9.0

Changelog: https://github.com/cleanlab/cleanlab/releases/tag/v2.9.0
---
 pkgs/development/python-modules/cleanlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
index e263c99526e4..827db22fe93c 100644
--- a/pkgs/development/python-modules/cleanlab/default.nix
+++ b/pkgs/development/python-modules/cleanlab/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cleanlab";
-  version = "2.8.0";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cleanlab";
     repo = "cleanlab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sgDQJy0iNxs3bIVuqV7LVEFC0jjlWvnqFzKr7ZDGmPo=";
+    hash = "sha256-0H4JTAc2tCtIFklGciXQ+TCWOiJ6kRkqcycJNeIpero=";
   };
 
   postPatch = ''
