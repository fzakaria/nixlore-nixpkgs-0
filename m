From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: add faukah to maintainers
Date: Sun, 22 Nov 2026 09:36:20 +0000
Message-ID: <591668.patch.93ff5a0e315c@nixpkgs.nixlore.dev>
In-Reply-To: <591668@nixpkgs.nixlore.dev>
References: <591668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591668/commits/93ff5a0e315c3cf964a3e465d8fb09cff731d5e2
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I42b70a3cd1a15b1214d9626eb9063f956a6a6964
---
 pkgs/by-name/sl/slack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index bdd7cad8659e..534dee8f553a 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -22,6 +22,7 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      faukah
       mmahut
       prince213
     ];
