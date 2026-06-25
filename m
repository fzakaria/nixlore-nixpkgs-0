From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lumen: improve meta
Date: Thu, 25 Jun 2026 20:08:59 +0000
Message-ID: <535385.patch.749e9997a6e5@nixpkgs.nixlore.dev>
In-Reply-To: <535385@nixpkgs.nixlore.dev>
References: <535385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535385/commits/749e9997a6e5965b5dc9e729c42b7ef634b27a12
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/lu/lumen/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix
index c80a233f2a1c..16f2556b2a10 100644
--- a/pkgs/by-name/lu/lumen/package.nix
+++ b/pkgs/by-name/lu/lumen/package.nix
@@ -37,8 +37,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "A fast terminal diff viewer and code review TUI";
+    description = "Fast terminal diff viewer and code review TUI";
     homepage = "https://github.com/jnsahaj/lumen";
+    changelog = "https://github.com/jnsahaj/lumen/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Br1ght0ne ];
     mainProgram = "lumen";
