From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanvision: fix license
Date: Mon, 21 Sep 2026 10:05:45 +0000
Message-ID: <565482.patch.e7a6686c3de0@nixpkgs.nixlore.dev>
In-Reply-To: <565482@nixpkgs.nixlore.dev>
References: <565482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565482/commits/e7a6686c3de0955f505bb445375ea263cd7b8394
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/cleanvision/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cleanvision/default.nix b/pkgs/development/python-modules/cleanvision/default.nix
index bef73aaace86..c22834d12a6e 100644
--- a/pkgs/development/python-modules/cleanvision/default.nix
+++ b/pkgs/development/python-modules/cleanvision/default.nix
@@ -83,7 +83,7 @@ buildPythonPackage (finalAttrs: {
     description = "Automatically find issues in image datasets and practice data-centric computer vision";
     homepage = "https://github.com/cleanlab/cleanvision";
     changelog = "https://github.com/cleanlab/cleanvision/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 })
