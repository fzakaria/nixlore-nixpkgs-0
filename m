From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] broswers: fix license
Date: Fri, 13 Nov 2026 11:32:22 +0000
Message-ID: <587622.patch.56a37a4a2e6f@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/56a37a4a2e6f45fa7d5da7e3c6c64b8dfcee21a9
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/br/browsers/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
index f7448077f1ac..2e3e74e58df8 100644
--- a/pkgs/by-name/br/browsers/package.nix
+++ b/pkgs/by-name/br/browsers/package.nix
@@ -59,7 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Open the right browser at the right time";
     homepage = "https://browsers.software";
     changelog = "https://github.com/Browsers-software/browsers/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
     maintainers = with lib.maintainers; [ ravenz46 ];
     mainProgram = "browsers";
   };
