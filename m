From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] upgrade-assistant: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:54 +0000
Message-ID: <559749.patch.f9a1935ad9c0@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/f9a1935ad9c0565048c5e53a6138f6c76673fd18
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upgrade-assistant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upgrade-assistant/package.nix b/pkgs/by-name/up/upgrade-assistant/package.nix
index 7e8a91bc3435..9378f107232b 100644
--- a/pkgs/by-name/up/upgrade-assistant/package.nix
+++ b/pkgs/by-name/up/upgrade-assistant/package.nix
@@ -10,7 +10,7 @@ buildDotnetGlobalTool {
     description = "Tool to assist developers in upgrading .NET Framework applications to .NET 6 and beyond";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ khaneliman ];
-    mainProgram = "ugprade-assistant";
+    mainProgram = "upgrade-assistant";
     platforms = lib.platforms.all;
   };
 }
