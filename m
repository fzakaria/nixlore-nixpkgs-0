From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] diskwatch: change homepage
Date: Wed, 12 Aug 2026 07:47:43 +0000
Message-ID: <551775.patch.66ff4d5a1269@nixpkgs.nixlore.dev>
In-Reply-To: <551775@nixpkgs.nixlore.dev>
References: <551775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551775/commits/66ff4d5a1269555a2030834a1fe65718ecafeb6b
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskwatch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index 0831b0de583a..af5bba086197 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Single-host, read-only disk diagnostics TUI";
-    homepage = "https://github.com/matthart1983/diskwatch";
+    homepage = "https://www.netwatchlabs.com/labs/diskwatch";
     changelog = "https://github.com/matthart1983/diskwatch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
