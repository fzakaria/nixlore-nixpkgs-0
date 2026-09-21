From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openhomedevice: 2.6 -> 2.7
Date: Mon, 21 Sep 2026 09:49:45 +0000
Message-ID: <565479.patch.753240be6df5@nixpkgs.nixlore.dev>
In-Reply-To: <565479@nixpkgs.nixlore.dev>
References: <565479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565479/commits/753240be6df512b11d54487c3482ee43b417cecc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openhomedevice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index 85ea9b68c1b6..ad3ab542b4c0 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openhomedevice";
-  version = "2.6";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = "openhomedevice";
     tag = finalAttrs.version;
-    hash = "sha256-vAOPsoZoDrsl2KQeZHlh0UC1ay3nnkdfk05xMkpsp3A=";
+    hash = "sha256-Nz9xGB/ugcVy97HN8QIks0bpN+27d5Jv3yHq39OW9x0=";
   };
 
   build-system = [ setuptools ];
