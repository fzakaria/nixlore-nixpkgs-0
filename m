From: "William Bezuidenhout" <william.bezuidenhout@sourcegraph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src-cli: add burmudar as maintainer
Date: Wed, 20 May 2026 09:28:50 +0000
Message-ID: <522190.patch.3695e88a819f@nixpkgs.nixlore.dev>
In-Reply-To: <522190@nixpkgs.nixlore.dev>
References: <522190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522190/commits/3695e88a819f93cc5bda9bcb33b58b79a91fb62d
X-GitHub-Login: burmudar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index b01a994eb985..f4c25e305644 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -44,6 +44,7 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       keegancsmith
+      burmudar
     ];
     mainProgram = "src";
   };
