From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] home-assistant-custom-components.midea_ac: drop emilylange as maintainer
Date: Sat, 22 Aug 2026 00:30:23 +0000
Message-ID: <555258.patch.52e9a77672f2@nixpkgs.nixlore.dev>
In-Reply-To: <555258@nixpkgs.nixlore.dev>
References: <555258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555258/commits/52e9a77672f23f906b75c5d5b4c0a8598a4b1cdb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/midea_ac/package.nix        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
index 0e34d0272cfe..7b55c1bcbd3e 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
@@ -33,7 +33,6 @@ buildHomeAssistantComponent rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hexa
-      emilylange
     ];
   };
 }
