From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] scrot: add ethancedwards8 as maintainer
Date: Sat, 16 May 2026 08:53:41 +0000
Message-ID: <520768.patch.2e8d74827a7e@nixpkgs.nixlore.dev>
In-Reply-To: <520768@nixpkgs.nixlore.dev>
References: <520768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520768/commits/2e8d74827a7ef5b92ddf855b5fb33a610569f9f1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sc/scrot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 967a3cf98a83..61de0243034e 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command-line screen capture utility";
     mainProgram = "scrot";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
     license = lib.licenses.mitAdvertising;
   };
 })
