From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] discordchatexporter-desktop: fix changelog
Date: Sat, 11 Jul 2026 02:49:23 +0000
Message-ID: <540594.patch.0279a2317e70@nixpkgs.nixlore.dev>
In-Reply-To: <540594@nixpkgs.nixlore.dev>
References: <540594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540594/commits/0279a2317e70bd929470ff69494668f224a69a17
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog file was replaced by Github's release notes

(cherry picked from commit 0fa827275867a97e3535f7869ffd16657cd3c84f)
---
 pkgs/by-name/di/discordchatexporter-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index d0b55de58d9f..903bb1f90088 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -39,7 +39,7 @@ buildDotnetModule rec {
     description = "Tool to export Discord chat logs to a file (GUI version)";
     homepage = "https://github.com/Tyrrrz/DiscordChatExporter";
     license = lib.licenses.gpl3Plus;
-    changelog = "https://github.com/Tyrrrz/DiscordChatExporter/blob/${version}/Changelog.md";
+    changelog = "https://github.com/Tyrrrz/DiscordChatExporter/releases/tag/${version}";
     maintainers = with lib.maintainers; [ willow ];
     platforms = [
       "x86_64-linux"
