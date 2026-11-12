From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] webhook: add changelog
Date: Thu, 12 Nov 2026 17:32:19 +0000
Message-ID: <587276.patch.e7377088276a@nixpkgs.nixlore.dev>
In-Reply-To: <587276@nixpkgs.nixlore.dev>
References: <587276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587276/commits/e7377088276a7603beb6d019a48729d862146af9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index 58edd3c3f3ef..fd02d62a99ad 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -35,6 +35,7 @@ buildGoModule (finalAttrs: {
     description = "Incoming webhook server that executes shell commands";
     mainProgram = "webhook";
     homepage = "https://github.com/adnanh/webhook";
+    changelog = "https://github.com/adnanh/webhook/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.quantenzitrone ];
   };
