From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hier-config: 4.0.0b1 -> 4.0.0b3
Date: Mon, 31 Aug 2026 21:40:02 +0000
Message-ID: <558564.patch.ddbd0f7b086c@nixpkgs.nixlore.dev>
In-Reply-To: <558564@nixpkgs.nixlore.dev>
References: <558564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558564/commits/ddbd0f7b086cadc07c9cf60eda341aafb741e04f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netdevops/hier_config/compare/v4.0.0b1...v4.0.0b3

Changelog: https://github.com/netdevops/hier_config/releases/tag/v4.0.0b3
---
 pkgs/development/python-modules/hier-config/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hier-config/default.nix b/pkgs/development/python-modules/hier-config/default.nix
index 6d9a5a5f6662..390a1d9d2921 100644
--- a/pkgs/development/python-modules/hier-config/default.nix
+++ b/pkgs/development/python-modules/hier-config/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hier-config";
-  version = "4.0.0b1";
+  version = "4.0.0b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netdevops";
     repo = "hier_config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EpoMBAg1gLjEMWmAgkni2cI9HPvINMQx4CjuNAIrkSA=";
+    hash = "sha256-44Cn+veFM0IRdDiSpw2wYxFwT4Q0+Obp4Lm+iSFgbRU=";
   };
 
   build-system = [ poetry-core ];
