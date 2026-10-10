From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hedgemodmanager: add `keenanweaver` to maintainers
Date: Sat, 10 Oct 2026 00:05:00 +0000
Message-ID: <572289.patch.c24141d26007@nixpkgs.nixlore.dev>
In-Reply-To: <572289@nixpkgs.nixlore.dev>
References: <572289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572289/commits/c24141d26007eb42f3954bd79486b107bff0b261
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgemodmanager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hedgemodmanager/package.nix b/pkgs/by-name/he/hedgemodmanager/package.nix
index 48cd2d77bb3f..2e6ac674b8bb 100644
--- a/pkgs/by-name/he/hedgemodmanager/package.nix
+++ b/pkgs/by-name/he/hedgemodmanager/package.nix
@@ -61,7 +61,7 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/hedge-dev/HedgeModManager";
     changelog = "https://github.com/hedge-dev/HedgeModManager/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.keenanweaver ];
     platforms = lib.platforms.linux;
     mainProgram = "HedgeModManager.UI";
   };
