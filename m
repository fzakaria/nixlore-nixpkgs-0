From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-run: 0.16.2 -> 0.16.3
Date: Thu, 12 Nov 2026 16:07:34 +0000
Message-ID: <587254.patch.8ba76ab6a49d@nixpkgs.nixlore.dev>
In-Reply-To: <587254@nixpkgs.nixlore.dev>
References: <587254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587254/commits/8ba76ab6a49d4c9d337a4dbeb288ce09cf6b3581
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-run/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-run/default.nix b/pkgs/development/python-modules/google-cloud-run/default.nix
index 21f1ef12743a..a947c08f681f 100644
--- a/pkgs/development/python-modules/google-cloud-run/default.nix
+++ b/pkgs/development/python-modules/google-cloud-run/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-run";
-  version = "0.16.2";
+  version = "0.16.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_run";
     inherit (finalAttrs) version;
-    hash = "sha256-SA7N6JsY3JmqxFhASPZHfoVgAq9Neo56briUgB0BGQs=";
+    hash = "sha256-OofbkBIFljmww9jz8F1KaSwfe0F8ZnzMp7gM2kfKpiI=";
   };
 
   build-system = [ setuptools ];
