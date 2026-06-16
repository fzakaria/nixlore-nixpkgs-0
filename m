From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nezha-theme-user: correct license
Date: Tue, 16 Jun 2026 05:48:07 +0000
Message-ID: <532196.patch.6f61925601a9@nixpkgs.nixlore.dev>
In-Reply-To: <532196@nixpkgs.nixlore.dev>
References: <532196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532196/commits/6f61925601a92f0112fa3c1f6de202bc37f3a599
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
