From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] throne: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:52 +0000
Message-ID: <545398.patch.0ff1209768b4@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/0ff1209768b48c9e7e36b8fdd56bd566dcf18950
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index d0266acdfa56..1a4d4a07f668 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -156,6 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Qt based cross-platform GUI proxy configuration manager";
     homepage = "https://github.com/throneproj/Throne";
+    changelog = "https://github.com/throneproj/Throne/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "Throne";
     maintainers = with lib.maintainers; [
