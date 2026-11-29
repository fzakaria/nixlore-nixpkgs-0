From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: disable test_data_utils
Date: Sun, 29 Nov 2026 16:28:35 +0000
Message-ID: <595111.patch.27644da2b6a2@nixpkgs.nixlore.dev>
In-Reply-To: <595111@nixpkgs.nixlore.dev>
References: <595111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595111/commits/27644da2b6a253e21379f296f0a9f0a37f2b426a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_data_utils tries to download example datasets from github during checkPhase.
---
 pkgs/development/python-modules/ultralytics/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 97c051b3d0eb..35ddc003b47e 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -93,6 +93,7 @@ buildPythonPackage (finalAttrs: {
     "test_predict_gray_and_4ch"
     "test_all_model_yamls"
     "test_data_annotator"
+    "test_data_utils"
     "test_labels_and_crops"
     "test_model_embeddings"
     "test_model_methods"
