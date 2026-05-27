From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unifiedpush-common-proxies: adopt by zimward
Date: Wed, 27 May 2026 20:07:47 +0000
Message-ID: <524990.patch.69e69982e87b@nixpkgs.nixlore.dev>
In-Reply-To: <524990@nixpkgs.nixlore.dev>
References: <524990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524990/commits/69e69982e87b087eb9f3320f78ca2e18e0bcdf27
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifiedpush-common-proxies/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix b/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
index 7aa519269700..770521002496 100644
--- a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
+++ b/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     description = "Set of rewrite proxies and gateways for UnifiedPush";
     homepage = "https://github.com/UnifiedPush/common-proxies";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.zimward ];
     mainProgram = "up_rewrite";
   };
 })
