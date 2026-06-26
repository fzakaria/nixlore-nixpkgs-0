From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-run: 0.16.0 -> 0.16.1
Date: Fri, 26 Jun 2026 01:59:33 +0000
Message-ID: <535448.patch.e4833fb7f4db@nixpkgs.nixlore.dev>
In-Reply-To: <535448@nixpkgs.nixlore.dev>
References: <535448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535448/commits/e4833fb7f4dbfe642d169e96c703c848bcfab257
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-run/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-run/default.nix b/pkgs/development/python-modules/google-cloud-run/default.nix
index b71d53b4a349..0bfc5c88ece4 100644
--- a/pkgs/development/python-modules/google-cloud-run/default.nix
+++ b/pkgs/development/python-modules/google-cloud-run/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-run";
-  version = "0.16.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_run";
     inherit (finalAttrs) version;
-    hash = "sha256-1Sz05q03Aq5Iysz2q8q1Q6/ub2HCpux1PMYqMeW2KfE=";
+    hash = "sha256-Vov3/Ouo+ESjm2mFio5kL2zKJ+q3JGxiHZ00HCibEVg=";
   };
 
   build-system = [ setuptools ];
