From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-development: fix darwin hash
Date: Wed, 13 May 2026 09:23:16 +0000
Message-ID: <519725.patch.e802280d6b1f@nixpkgs.nixlore.dev>
In-Reply-To: <519725@nixpkgs.nixlore.dev>
References: <519725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519725/commits/e802280d6b1fee7952e34b6486c2b445c2e2b87c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eed72ad42a65cefca48d695f57c9ccd018d7e899)
---
 .../networking/instant-messengers/discord/sources.json          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/sources.json b/pkgs/applications/networking/instant-messengers/discord/sources.json
index 2e03ff5d0ed4..63eca3c991a1 100644
--- a/pkgs/applications/networking/instant-messengers/discord/sources.json
+++ b/pkgs/applications/networking/instant-messengers/discord/sources.json
@@ -25,7 +25,7 @@
     "version": "0.0.1040"
   },
   "osx-development": {
-    "hash": "sha256-gQL2ibCxqHsSbMu5Cor+RbioNdbuupJo8JoP4PWmJyA=",
+    "hash": "sha256-dCRl0gpxFdnEa81sSymj8Te0+KmmI9uXsmCXSY1EeNw=",
     "url": "https://development.dl2.discordapp.net/apps/osx/0.0.119/DiscordDevelopment.dmg",
     "version": "0.0.119"
   },
