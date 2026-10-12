From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprland: 3.4.4 -> 3.4.5
Date: Mon, 12 Oct 2026 10:58:29 +0000
Message-ID: <573149.patch.21a825cfc1bb@nixpkgs.nixlore.dev>
In-Reply-To: <573149@nixpkgs.nixlore.dev>
References: <573149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573149/commits/21a825cfc1bbdc689f6eb48e44d9feadb363dc91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index 7bdfc933feb5..ea0dc57d7a88 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyprland";
-  version = "3.4.4";
+  version = "3.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "pyprland";
     tag = finalAttrs.version;
-    hash = "sha256-55AmOFz6g0zJLHuD6zdSkT6FZZA4biVPedRz6qqlIo4=";
+    hash = "sha256-a6GxaBeTTHYhr3T3OBRMaovY8hih+DA1nPq5gbqj1Os=";
   };
 
   build-system = [ python3Packages.hatchling ];
