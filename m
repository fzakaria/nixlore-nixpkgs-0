From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigdigger: fix license
Date: Wed, 07 Oct 2026 16:39:22 +0000
Message-ID: <571411.patch.62de786ae48c@nixpkgs.nixlore.dev>
In-Reply-To: <571411@nixpkgs.nixlore.dev>
References: <571411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571411/commits/62de786ae48c8a2f295e18c1946b62f53ba382bf
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/si/sigdigger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sigdigger/package.nix b/pkgs/by-name/si/sigdigger/package.nix
index 17f8c2f2bfa3..5f34b01c63e7 100644
--- a/pkgs/by-name/si/sigdigger/package.nix
+++ b/pkgs/by-name/si/sigdigger/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Qt-based digital signal analyzer, using Suscan core and Sigutils DSP library";
     mainProgram = "SigDigger";
     homepage = "https://github.com/BatchDrake/SigDigger";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       polygon
