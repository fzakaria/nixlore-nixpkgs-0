From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aioharmony: add changelog to meta
Date: Sat, 19 Sep 2026 08:39:39 +0000
Message-ID: <564835.patch.16dfd1f30615@nixpkgs.nixlore.dev>
In-Reply-To: <564835@nixpkgs.nixlore.dev>
References: <564835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564835/commits/16dfd1f30615644e31675c5bf6c3c8eb54fd784a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioharmony/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index 1275f3d2de5c..9bf77f30410d 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -43,8 +43,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/Harmony-Libs/aioharmony";
     description = "Python library for interacting with the Logitech Harmony devices";
+    homepage = "https://github.com/Harmony-Libs/aioharmony";
+    changelog = "https://github.com/Harmony-Libs/aioharmony/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ oro ];
     mainProgram = "aioharmony";
