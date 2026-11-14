From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ga4gh: 2.3.3 -> 2.4.0-a6
Date: Sat, 14 Nov 2026 13:57:56 +0000
Message-ID: <588184.patch.ff0001e731f5@nixpkgs.nixlore.dev>
In-Reply-To: <588184@nixpkgs.nixlore.dev>
References: <588184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588184/commits/ff0001e731f57dbec084e89dea8b7a581f6e600a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ga4gh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ga4gh/default.nix b/pkgs/development/python-modules/ga4gh/default.nix
index 17b26b8b98e7..22c45d9a9d67 100644
--- a/pkgs/development/python-modules/ga4gh/default.nix
+++ b/pkgs/development/python-modules/ga4gh/default.nix
@@ -20,13 +20,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "ga4gh.vrs";
-  version = "2.3.3";
+  version = "2.4.0-a6";
 
   src = fetchFromGitHub {
     owner = "ga4gh";
     repo = "vrs-python";
     tag = finalAttrs.version;
-    hash = "sha256-6ULUSnrJmIo6ne4cCNAgZDKcGSsffUhKXZ0/5RjbSAA=";
+    hash = "sha256-SIbbPWEgQGHMydoTAi04wsrBe59SjG/3kF75KE04nsw=";
   };
 
   pyproject = true;
