From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-datastore: 2.27.0 -> 2.27.2
Date: Wed, 25 Nov 2026 00:08:11 +0000
Message-ID: <592745.patch.7cb3b85ee61a@nixpkgs.nixlore.dev>
In-Reply-To: <592745@nixpkgs.nixlore.dev>
References: <592745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592745/commits/7cb3b85ee61ad434ba0872a7581bd8c11625efc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-datastore/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-datastore/default.nix b/pkgs/development/python-modules/google-cloud-datastore/default.nix
index df23cd1092ac..6a817ac96876 100644
--- a/pkgs/development/python-modules/google-cloud-datastore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-datastore/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-datastore";
-  version = "2.27.0";
+  version = "2.27.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_datastore";
     inherit (finalAttrs) version;
-    hash = "sha256-4sNS78FW9ruUI2U7JOFQTO9LTYjg/s5aSN6cSKDQ7Uw=";
+    hash = "sha256-15K8wc3mVVxuwXnEG4LQsuVr7d988LXdL0OhKRCDus0=";
   };
 
   build-system = [ setuptools ];
