From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcuboot-imgtool: 2.5.0 -> 2.5.1
Date: Tue, 01 Dec 2026 17:09:58 +0000
Message-ID: <596183.patch.72899fc5c2ac@nixpkgs.nixlore.dev>
In-Reply-To: <596183@nixpkgs.nixlore.dev>
References: <596183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596183/commits/72899fc5c2acf7b04575c48d97932c224dd05500
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mcu-tools/mcuboot/blob/4ad66c8fcea2bb80156274d25df0d239e2142d02/docs/release-notes.md#version-251

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
index 80d0e36df8e5..3617891d9bae 100644
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcuboot-imgtool";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "imgtool";
-    hash = "sha256-ImtQKb6wzbSQCV7dWcz6Mu36ezFFDCaDtEsau3cugNk=";
+    hash = "sha256-G/BdP/vFR8XLjqcyRPnN0LGIFuztlaPETK2+w3yjvNI=";
   };
 
   passthru.updateScript = nix-update-script { };
