From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] landrun: fix license
Date: Mon, 21 Sep 2026 15:53:35 +0000
Message-ID: <565593.patch.ff4cc41495fa@nixpkgs.nixlore.dev>
In-Reply-To: <565593@nixpkgs.nixlore.dev>
References: <565593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565593/commits/ff4cc41495faa2b96f4b4fcf9199d15a8fd0297c
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/la/landrun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
index 204b74d96aee..05eab22d5c55 100644
--- a/pkgs/by-name/la/landrun/package.nix
+++ b/pkgs/by-name/la/landrun/package.nix
@@ -102,7 +102,7 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/Zouuup/landrun";
     changelog = "https://github.com/Zouuup/landrun/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.mit;
     maintainers = [
       lib.maintainers.fliegendewurst
       lib.maintainers.bpeetz
