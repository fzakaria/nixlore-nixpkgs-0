From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! discord: refactor to use callPackage
Date: Sun, 28 Sep 2025 20:00:36 +0000
Message-ID: <446990.patch.9e846ebd3a16@nixpkgs.nixlore.dev>
In-Reply-To: <446990@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990/commits/9e846ebd3a1665e69ebe57093cc00c4f4d88c1de
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../networking/instant-messengers/discord/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index e26a9819eccb..70a8321d6149 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -161,6 +161,3 @@ lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ]
     }
   )
 )
-// {
-  supportedSystems = builtins.attrNames variants;
-}
