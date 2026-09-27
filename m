From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] common-proxies: use correct homepage url
Date: Sun, 27 Sep 2026 13:44:26 +0000
Message-ID: <567500.patch.cb09c5dff99c@nixpkgs.nixlore.dev>
In-Reply-To: <567500@nixpkgs.nixlore.dev>
References: <567500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567500/commits/cb09c5dff99cd24f59c2b82f90a1c92e98eb6389
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/common-proxies/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/common-proxies/package.nix b/pkgs/by-name/co/common-proxies/package.nix
index 96cf82086094..dc5a24307898 100644
--- a/pkgs/by-name/co/common-proxies/package.nix
+++ b/pkgs/by-name/co/common-proxies/package.nix
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Set of rewrite proxies and gateways for UnifiedPush";
-    homepage = "https://github.com/UnifiedPush/common-proxies";
+    homepage = "https://codeberg.org/UnifiedPush/common-proxies";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.zimward ];
     mainProgram = "common-proxies";
