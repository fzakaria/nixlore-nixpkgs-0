From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] slack: add meta.mainDarwinApp
Date: Wed, 08 Jul 2026 07:57:10 +0000
Message-ID: <539500.patch.e59c5479c0f6@nixpkgs.nixlore.dev>
In-Reply-To: <539500@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500/commits/e59c5479c0f6b50f7316449fdd60ea5b9a2e2c35
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sl/slack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index 897537c4fe83..bdd7cad8659e 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -30,6 +30,7 @@ let
       "aarch64-darwin"
     ];
     mainProgram = "slack";
+    mainDarwinApp = "Slack.app";
   };
 in
 callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
