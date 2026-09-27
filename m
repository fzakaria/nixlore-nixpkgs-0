From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-metadata: 0.3.5 -> 0.4.0
Date: Sun, 27 Sep 2026 18:54:18 +0000
Message-ID: <567596.patch.8c18574308fe@nixpkgs.nixlore.dev>
In-Reply-To: <567596@nixpkgs.nixlore.dev>
References: <567596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567596/commits/8c18574308feefb7ccfc7cc089e83bb762d1d832
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linode-metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-metadata/default.nix b/pkgs/development/python-modules/linode-metadata/default.nix
index caa40b6bdbfb..753e392dae4d 100644
--- a/pkgs/development/python-modules/linode-metadata/default.nix
+++ b/pkgs/development/python-modules/linode-metadata/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "linode-metadata";
-  version = "0.3.5";
+  version = "0.4.0";
 
   src = fetchPypi {
     pname = "linode_metadata";
     inherit version;
-    hash = "sha256-fYPhZ3FzzEyHAhJsfAzgnWeAF/0k/di4Ce+MNiu7gP4=";
+    hash = "sha256-wc2XYkJu9GfDh+QK86nn2OYZteBe1oDyJ6cJ2wcENYk=";
   };
 
   pyproject = true;
