From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rembg: remove defelo from maintainers
Date: Tue, 10 Nov 2026 19:11:11 +0000
Message-ID: <586333.patch.fb1fb6bc58ea@nixpkgs.nixlore.dev>
In-Reply-To: <586333@nixpkgs.nixlore.dev>
References: <586333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586333/commits/fb1fb6bc58ea0ec06a59ae04bf8d3df83790e091
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rembg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
index 40ac9e331e70..393382b2b84d 100644
--- a/pkgs/development/python-modules/rembg/default.nix
+++ b/pkgs/development/python-modules/rembg/default.nix
@@ -141,7 +141,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/danielgatis/rembg";
     changelog = "https://github.com/danielgatis/rembg/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
     mainProgram = "rembg";
   };
 })
