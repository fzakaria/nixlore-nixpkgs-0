From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.nvidia-dali: add 81reap as a maintainer
Date: Mon, 16 Nov 2026 00:55:28 +0000
Message-ID: <588831.patch.769e51528943@nixpkgs.nixlore.dev>
In-Reply-To: <588831@nixpkgs.nixlore.dev>
References: <588831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588831/commits/769e515289437c2068b07ee428f72119b9c514ba
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvidia-dali/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-dali/default.nix b/pkgs/development/python-modules/nvidia-dali/default.nix
index 25cbc08127bc..c6044f730731 100644
--- a/pkgs/development/python-modules/nvidia-dali/default.nix
+++ b/pkgs/development/python-modules/nvidia-dali/default.nix
@@ -167,7 +167,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/NVIDIA/DALI";
     changelog = "https://github.com/NVIDIA/DALI/releases/tag/${finalAttrs.src.tag}";
     inherit (dali.meta) license platforms;
-    maintainers = with lib.maintainers; [ connorbaker ];
+    maintainers = with lib.maintainers; [
+      _81reap
+      connorbaker
+    ];
     teams = [ lib.teams.cuda ];
   };
 })
