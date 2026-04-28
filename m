From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/42] pixi: update changelog
Date: Tue, 28 Apr 2026 22:01:18 +0000
Message-ID: <514568.patch.6076ccd4baba@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/6076ccd4babae4b17408ad45ab86238377ce30af
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index f5aa1c8cdfd8..5c491c9daf42 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Package management made easy";
     homepage = "https://pixi.sh/";
-    changelog = "https://pixi.sh/latest/CHANGELOG";
+    changelog = "https://pixi.prefix.dev/latest/CHANGELOG/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       esteve
