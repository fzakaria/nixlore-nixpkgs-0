From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.lxmf: use `reticulum` license
Date: Thu, 25 Jun 2026 10:01:23 +0000
Message-ID: <535222.patch.75c8a9218276@nixpkgs.nixlore.dev>
In-Reply-To: <535222@nixpkgs.nixlore.dev>
References: <535222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535222/commits/75c8a921827666d9b6e3e18b830a4143d577fb36
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxmf/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 250aa3174f69..6cd879024eef 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -46,9 +46,7 @@ buildPythonPackage (finalAttrs: {
     description = "Lightweight Extensible Message Format for Reticulum";
     homepage = "https://github.com/markqvist/lxmf";
     changelog = "https://github.com/markqvist/LXMF/releases/tag/${finalAttrs.src.tag}";
-    # Reticulum License
-    # https://github.com/markqvist/LXMF/blob/master/LICENSE
-    license = lib.licenses.unfree;
+    license = lib.licenses.reticulum;
     maintainers = with lib.maintainers; [
       drupol
       fab
