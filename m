From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] discordchatexporter-desktop: add phanirithvij to maintainers
Date: Sat, 11 Jul 2026 02:49:26 +0000
Message-ID: <540594.patch.39aec6465e42@nixpkgs.nixlore.dev>
In-Reply-To: <540594@nixpkgs.nixlore.dev>
References: <540594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540594/commits/39aec6465e427a013e41070277633bcfb8d00913
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 4a063a7aee4a5305bc91a4dd85f882fdfd9b095a)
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
