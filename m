From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firecrawl-py: 2.8.0 -> 3.0.0
Date: Sun, 12 Apr 2026 02:03:48 +0000
Message-ID: <509151.patch.7952e5d82c94@nixpkgs.nixlore.dev>
In-Reply-To: <509151@nixpkgs.nixlore.dev>
References: <509151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509151/commits/7952e5d82c94501011752df969d62317fbf1fd93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firecrawl-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
index efc8e3752b31..8e8d2467499d 100644
--- a/pkgs/development/python-modules/firecrawl-py/default.nix
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "firecrawl-py";
-  version = "2.8.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mendableai";
     repo = "firecrawl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7dB3jdp5jkRiNx63C5sjs3t85fuz5vzurfvYY5jWQyU=";
+    hash = "sha256-pUysBkPQv/sDQFwHC/rpGyza/bL8Mj9EbvETpFikQK0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/apps/python-sdk";
