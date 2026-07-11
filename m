From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] discordchatexporter-desktop: add phanirithvij to maintainers
Date: Sat, 11 Jul 2026 02:11:40 +0000
Message-ID: <540587.patch.4a063a7aee4a@nixpkgs.nixlore.dev>
In-Reply-To: <540587@nixpkgs.nixlore.dev>
References: <540587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540587/commits/4a063a7aee4a5305bc91a4dd85f882fdfd9b095a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/di/discordchatexporter-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index d507a5179f25..98d4e8675dc3 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -37,7 +37,10 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/Tyrrrz/DiscordChatExporter";
     license = lib.licenses.gpl3Plus;
     mainProgram = "discordchatexporter";
-    maintainers = with lib.maintainers; [ willow ];
+    maintainers = with lib.maintainers; [
+      phanirithvij
+      willow
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
