From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] discordchatexporter-cli: add phanirithvij to maintainers
Date: Sat, 11 Jul 2026 02:49:28 +0000
Message-ID: <540594.patch.8c082bbee61b@nixpkgs.nixlore.dev>
In-Reply-To: <540594@nixpkgs.nixlore.dev>
References: <540594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540594/commits/8c082bbee61b271145234f13aad09d775087bb79
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b244ad39216f97a6a331d8b62426960f81067834)
---
 pkgs/by-name/di/discordchatexporter-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordchatexporter-cli/package.nix b/pkgs/by-name/di/discordchatexporter-cli/package.nix
index dfa8b59f18e2..846d82ac1b47 100644
--- a/pkgs/by-name/di/discordchatexporter-cli/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-cli/package.nix
@@ -43,7 +43,7 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/Tyrrrz/DiscordChatExporter";
     license = lib.licenses.gpl3Plus;
     mainProgram = "discordchatexporter-cli";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ phanirithvij ];
     platforms = lib.platforms.unix;
   };
 })
