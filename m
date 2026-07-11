From: "David Alexander Pfeiffer" <20278364+davidmc971@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] discordchatexporter-desktop: support aarch64-linux
Date: Sat, 11 Jul 2026 02:49:21 +0000
Message-ID: <540594.patch.799257b8c0ef@nixpkgs.nixlore.dev>
In-Reply-To: <540594@nixpkgs.nixlore.dev>
References: <540594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540594/commits/799257b8c0efd72becdee815b3e6cc220743d728
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e7159ede3180958d0d5e58c90f81511d7906a3b)
---
 pkgs/by-name/di/discordchatexporter-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index b9138fd54c71..d0b55de58d9f 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -41,7 +41,10 @@ buildDotnetModule rec {
     license = lib.licenses.gpl3Plus;
     changelog = "https://github.com/Tyrrrz/DiscordChatExporter/blob/${version}/Changelog.md";
     maintainers = with lib.maintainers; [ willow ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "discordchatexporter";
   };
 }
