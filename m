From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sensorpush-ha: 1.3.2 -> 1.3.3
Date: Fri, 23 Oct 2026 23:06:59 +0000
Message-ID: <578081.patch.7120ae7f300b@nixpkgs.nixlore.dev>
In-Reply-To: <578081@nixpkgs.nixlore.dev>
References: <578081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578081/commits/7120ae7f300b48f2d693c104afae1831322d86a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sensorpush-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sensorpush-ha/default.nix b/pkgs/development/python-modules/sensorpush-ha/default.nix
index 647104ee4aea..1859e00ca727 100644
--- a/pkgs/development/python-modules/sensorpush-ha/default.nix
+++ b/pkgs/development/python-modules/sensorpush-ha/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "sensorpush-ha";
-  version = "1.3.2";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sstallion";
     repo = "sensorpush-ha";
     tag = "v${version}";
-    hash = "sha256-Gs6WprGscr9fiu78S0OY6624LA87Of7OWkNNnaWIxJk=";
+    hash = "sha256-BsNPON2jYeqddd4vZF7SUhaXFT6AzPitcqL1sI/St/A=";
   };
 
   build-system = [ setuptools ];
