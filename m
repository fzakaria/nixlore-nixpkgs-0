From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nezha-theme-user: correct license
Date: Wed, 17 Jun 2026 13:28:18 +0000
Message-ID: <532669.patch.20b9600aae5f@nixpkgs.nixlore.dev>
In-Reply-To: <532669@nixpkgs.nixlore.dev>
References: <532669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532669/commits/20b9600aae5febb9fdba8f1338b5f64a306c5f1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f61925601a92f0112fa3c1f6de202bc37f3a599)
---
 pkgs/by-name/ne/nezha-theme-user/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
index 561fee4b36ba..476c9229c04d 100644
--- a/pkgs/by-name/ne/nezha-theme-user/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-user/package.nix
@@ -56,7 +56,7 @@ buildNpmPackage (finalAttrs: {
     description = "Nezha monitoring user frontend based on next.js";
     changelog = "https://github.com/hamster1963/nezha-dash-v2/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/hamster1963/nezha-dash-v2";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ moraxyc ];
   };
 })
