From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-development: fix darwin hash
Date: Fri, 03 Apr 2026 15:42:31 +0000
Message-ID: <506324.patch.eed72ad42a65@nixpkgs.nixlore.dev>
In-Reply-To: <506324@nixpkgs.nixlore.dev>
References: <506324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506324/commits/eed72ad42a65cefca48d695f57c9ccd018d7e899
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
