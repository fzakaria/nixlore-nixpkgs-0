From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwok: use platforms.unix
Date: Thu, 17 Jul 2025 18:03:58 +0000
Message-ID: <426165.patch.3161a929dfc8@nixpkgs.nixlore.dev>
In-Reply-To: <426165@nixpkgs.nixlore.dev>
References: <426165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426165/commits/3161a929dfc8cf512fe4342e21c91129ae39cff4
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable darwin builds

Signed-off-by: Anthony Rabbito <arabbito@coreweave.com>
---
 pkgs/by-name/kw/kwok/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kw/kwok/package.nix b/pkgs/by-name/kw/kwok/package.nix
index b54e61db0084..763f4376cda2 100644
--- a/pkgs/by-name/kw/kwok/package.nix
+++ b/pkgs/by-name/kw/kwok/package.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     description = "Simulate massive Kubernetes clusters with low resource usage locally without kubelet";
     homepage = "https://kwok.sigs.k8s.io";
     changelog = "https://github.com/kubernetes-sigs/kwok/releases/tag/v${version}";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
   };
 }
