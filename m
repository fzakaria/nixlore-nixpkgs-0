From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyforeca: 0.4.0 -> 0.4.1
Date: Thu, 10 Dec 2026 07:43:02 +0000
Message-ID: <600210.patch.871f13e823f7@nixpkgs.nixlore.dev>
In-Reply-To: <600210@nixpkgs.nixlore.dev>
References: <600210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600210/commits/871f13e823f7f4955377b329400ff16cb5b45366
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyforeca/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyforeca/default.nix b/pkgs/development/python-modules/pyforeca/default.nix
index 6bb1b4240d48..21c512ec8449 100644
--- a/pkgs/development/python-modules/pyforeca/default.nix
+++ b/pkgs/development/python-modules/pyforeca/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyforeca";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "foreca-dev";
     repo = "pyforeca";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hqtBfg92u0yxhT24R1KehsF0GL2YFzvTgpRtsXUeJv0=";
+    hash = "sha256-njOxGhr5EvwQyjjejjs9CTmDmKtRmwkqm853i7KkbQM=";
   };
 
   build-system = [ hatchling ];
