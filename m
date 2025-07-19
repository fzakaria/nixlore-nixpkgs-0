From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] anubis: add meta.downloadPage
Date: Sat, 19 Jul 2025 13:19:19 +0000
Message-ID: <426666.patch.31597ce9a1c7@nixpkgs.nixlore.dev>
In-Reply-To: <426666@nixpkgs.nixlore.dev>
References: <426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426666/commits/31597ce9a1c7f89e0c7314847a2cebfd495c0415
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27dddb6876894c5ed13b689858dad5b1bbb72dde)
---
 pkgs/by-name/an/anubis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index b5a4aa2ed4fd..c91b81bd394c 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -74,6 +74,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Weighs the soul of incoming HTTP requests using proof-of-work to stop AI crawlers";
     homepage = "https://anubis.techaro.lol/";
+    downloadPage = "https://github.com/TecharoHQ/anubis";
     changelog = "https://github.com/TecharoHQ/anubis/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
