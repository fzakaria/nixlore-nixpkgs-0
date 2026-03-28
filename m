From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.withings-sync: 5.3.0 -> 5.3.2
Date: Sat, 28 Mar 2026 17:47:18 +0000
Message-ID: <504432.patch.707a0363db06@nixpkgs.nixlore.dev>
In-Reply-To: <504432@nixpkgs.nixlore.dev>
References: <504432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504432/commits/707a0363db06b3d5cbeedf5afb4cc5ff6f6de1da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/withings-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 210033536aeb..90a3657447ee 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "withings-sync";
-  version = "5.3.0";
+  version = "5.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaroslawhartman";
     repo = "withings-sync";
     tag = "v${version}";
-    hash = "sha256-Q9zOXQIdl4jpCK6a5Xp4kZK67MqudX0thDAkRmdL3AQ=";
+    hash = "sha256-1pDM5paSXPQCOG5LRFxnp19K1iHcsfrGC9e7SEyxUDs=";
   };
 
   postPatch = ''
