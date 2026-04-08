From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-cli: 0.5.6 -> 0.5.7
Date: Wed, 08 Apr 2026 23:19:21 +0000
Message-ID: <508107.patch.43ec484cac55@nixpkgs.nixlore.dev>
In-Reply-To: <508107@nixpkgs.nixlore.dev>
References: <508107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508107/commits/43ec484cac55a60dc938a390b3f1298dcd2331e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-cli/default.nix b/pkgs/development/python-modules/llama-index-cli/default.nix
index c0f0ad00bfcb..b8477e7a735b 100644
--- a/pkgs/development/python-modules/llama-index-cli/default.nix
+++ b/pkgs/development/python-modules/llama-index-cli/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-cli";
-  version = "0.5.6";
+  version = "0.5.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-ThTQcv6/Ym0F+CHQSoWN6N2cx8mDdmWKCrmEifWmvPc=";
+    hash = "sha256-n80Z69VhWsaQ0cK+RzOqRhBlBGQsF7CcaSh0CDezkZk=";
   };
 
   build-system = [ hatchling ];
