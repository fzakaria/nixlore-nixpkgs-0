From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] todesk: add c31io as maintainer
Date: Mon, 14 Sep 2026 06:40:09 +0000
Message-ID: <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
In-Reply-To: <563106@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106/commits/c58c6308bd56ebe1b6ccbb73db81787b97d10ac7
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6-astra)
---
 pkgs/by-name/to/todesk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 725d00ad2613..008f0be01c13 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -156,7 +156,10 @@ buildFHSEnv {
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    maintainers = with lib.maintainers; [
+      bot-wxt1221
+      c31io
+    ];
     mainProgram = "todesk";
   };
 }
