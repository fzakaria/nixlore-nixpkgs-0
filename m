From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelfed: add ngi team
Date: Mon, 29 Dec 2025 11:19:42 +0000
Message-ID: <475011.patch.145645aa4f40@nixpkgs.nixlore.dev>
In-Reply-To: <475011@nixpkgs.nixlore.dev>
References: <475011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475011/commits/145645aa4f404abc313d7513742b02bfa0272c41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pixelfed is an nlnet.nl grant recipient, therefore the NGI team has an
interest in maintaining it and keeping it updated.

Link: https://ngi.nixos.org/project/Pixelfed/

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit c4a6b87f1e318f256128d0e462cde73eb408f03a)
---
 pkgs/by-name/pi/pixelfed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index beff15a82c2f..e0e9235b0f45 100644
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
