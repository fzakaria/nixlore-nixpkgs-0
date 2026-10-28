From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] finalmouse-udev-rules: reword package description
Date: Wed, 28 Oct 2026 21:32:11 +0000
Message-ID: <580241.patch.4be04ce33920@nixpkgs.nixlore.dev>
In-Reply-To: <580241@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241/commits/4be04ce33920678204441ed2b1a304e113da5796
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finalmouse now also makes other peripherals
like keyboards
---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index 37d98a69a51a..2b6eba9f5d26 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/teamfinalmouse/xpanel-linux-permissions";
-    description = "udev rules that give NixOS permission to communicate with Finalmouse mice";
+    description = "udev rules that give NixOS permission to communicate with Finalmouse devices";
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
