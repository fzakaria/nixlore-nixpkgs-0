From: "Schahin Rouhanizadeh" <schahin@rouhanizadeh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluxcd: add SchahinRohani as maintainer
Date: Fri, 27 Feb 2026 23:11:23 +0000
Message-ID: <495022.patch.3379c4f6d58b@nixpkgs.nixlore.dev>
In-Reply-To: <495022@nixpkgs.nixlore.dev>
References: <495022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495022/commits/3379c4f6d58b2508d826375ac6712077bf595652
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 5a73e2d00676..bd9af2a9fb6c 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -82,6 +82,7 @@ buildGoModule.override { go = go_1_26; } rec {
     maintainers = with lib.maintainers; [
       jlesquembre
       ryan4yin
+      SchahinRohani
     ];
     mainProgram = "flux";
   };
