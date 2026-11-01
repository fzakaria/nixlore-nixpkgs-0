From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cuda-pathfinder: add cuda to meta.teams
Date: Sun, 01 Nov 2026 16:06:47 +0000
Message-ID: <581817.patch.93fbc8ba11d2@nixpkgs.nixlore.dev>
In-Reply-To: <581817@nixpkgs.nixlore.dev>
References: <581817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581817/commits/93fbc8ba11d2b210513178cace4be541c038e0a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 83dd01980ac8..0d8a909148cd 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://nvidia.github.io/cuda-python/cuda-pathfinder/${finalAttrs.version}/release/${finalAttrs.version}-notes.html";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    teams = [ lib.teams.cuda ];
     platforms = lib.platforms.linux;
   };
 })
