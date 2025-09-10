From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] python3Packages.comfyui-embedded-docs: 0.4.3 -> 0.5.4
Date: Wed, 10 Sep 2025 17:58:47 +0000
Message-ID: <441841.patch.e7087ed9bfac@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/e7087ed9bfac645ac077ac001fda028a5adc5b8d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfyui-embedded-docs/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-embedded-docs/default.nix b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
index a69a64bfdabd..2fff2467ec96 100644
--- a/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
+++ b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "comfyui-embedded-docs";
-  version = "0.4.3";
+  version = "0.5.4";
   pyproject = true;
 
   # no tags on github
   src = fetchPypi {
     pname = "comfyui_embedded_docs";
     inherit version;
-    hash = "sha256-HMKr+T65Bv50bb8caScbH1ACFrCgqg1IoIQhjOtxu6w=";
+    hash = "sha256-l9nGqG8uABMUWfcASoc+KA6AUjfjPQJp5hyHq2r1BiU=";
   };
   build-system = [ setuptools ];
 
