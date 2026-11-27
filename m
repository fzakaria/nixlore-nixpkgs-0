From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-logging: 3.17.0 -> 3.17.2
Date: Fri, 27 Nov 2026 17:10:51 +0000
Message-ID: <594266.patch.ea8008c25a7e@nixpkgs.nixlore.dev>
In-Reply-To: <594266@nixpkgs.nixlore.dev>
References: <594266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594266/commits/ea8008c25a7ee5e6fbb899e989f3e5c3f9888604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-logging/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index 3b254692bf52..4430193e60db 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -23,13 +23,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-logging";
-  version = "3.17.0";
+  version = "3.17.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_logging";
     inherit version;
-    hash = "sha256-1zQ/K4K0+ekkS/yKunrQNMQV+bu0Be0o0RJao30nC3I=";
+    hash = "sha256-UjuUC1LV8riEtaGJmBaOrcCgLAhVqb5YD2DYJNHKFzU=";
   };
 
   build-system = [ setuptools ];
