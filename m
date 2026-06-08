From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-cli: fix homepage to skip redirect to devin IDE online
Date: Mon, 08 Jun 2026 22:30:17 +0000
Message-ID: <529693.patch.68ae43d2ecd6@nixpkgs.nixlore.dev>
In-Reply-To: <529693@nixpkgs.nixlore.dev>
References: <529693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529693/commits/68ae43d2ecd65926011686ee492d38906c93d3c1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devin-cli/package.nix b/pkgs/by-name/de/devin-cli/package.nix
index bfa58bd3a255..0fca67927e68 100644
--- a/pkgs/by-name/de/devin-cli/package.nix
+++ b/pkgs/by-name/de/devin-cli/package.nix
@@ -81,7 +81,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Cognition's Devin Agent CLI";
-    homepage = "https://devin.ai/";
+    homepage = "https://devin.ai/cli";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     maintainers = with lib.maintainers; [
