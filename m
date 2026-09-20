From: "George Sandeep" <illustrio7077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cleanvision: fix licensing
Date: Sun, 20 Sep 2026 20:50:05 +0000
Message-ID: <565340.patch.f8375e1a5701@nixpkgs.nixlore.dev>
In-Reply-To: <565340@nixpkgs.nixlore.dev>
References: <565340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565340/commits/f8375e1a5701dc76daed1a4983f91409c37d2f56
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #564638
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
