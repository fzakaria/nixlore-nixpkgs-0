From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pathvector: fix license
Date: Wed, 23 Sep 2026 12:32:43 +0000
Message-ID: <566177.patch.35a1a0a0a04c@nixpkgs.nixlore.dev>
In-Reply-To: <566177@nixpkgs.nixlore.dev>
References: <566177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566177/commits/35a1a0a0a04cbdaaeb17f25455ccac7983487653
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/pa/pathvector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pathvector/package.nix b/pkgs/by-name/pa/pathvector/package.nix
index 953cae05115f..fc98813909cc 100644
--- a/pkgs/by-name/pa/pathvector/package.nix
+++ b/pkgs/by-name/pa/pathvector/package.nix
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Declarative edge routing platform that automates route optimization and control plane configuration";
     homepage = "https://pathvector.io";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewpi ];
     mainProgram = "pathvector";
   };
