From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelfed: add ngi team
Date: Mon, 29 Dec 2025 01:18:40 +0000
Message-ID: <474931.patch.c4a6b87f1e31@nixpkgs.nixlore.dev>
In-Reply-To: <474931@nixpkgs.nixlore.dev>
References: <474931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474931/commits/c4a6b87f1e318f256128d0e462cde73eb408f03a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pixelfed is an nlnet.nl grant recipient, therefore the NGI team has an
interest in maintaining it and keeping it updated.

Link: https://ngi.nixos.org/project/Pixelfed/

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pi/pixelfed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index a6c280df71e5..d2343eb3150a 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -44,7 +44,7 @@ php.buildComposerProject2 (finalAttrs: {
     description = "Federated image sharing platform";
     license = lib.licenses.agpl3Only;
     homepage = "https://pixelfed.org/";
-    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
     platforms = php.meta.platforms;
   };
 })
