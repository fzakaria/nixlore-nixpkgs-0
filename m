From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meteor: add meta.changelog
Date: Sun, 13 Sep 2026 11:00:34 +0000
Message-ID: <562855.patch.e828746b4ae9@nixpkgs.nixlore.dev>
In-Reply-To: <562855@nixpkgs.nixlore.dev>
References: <562855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562855/commits/e828746b4ae9cbcb44946202141b2bbc3864159f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index 499113461bd7..0131643ace74 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -123,6 +123,7 @@ stdenv.mkDerivation {
   passthru.updateScript = ./update.sh;
 
   meta = {
+    changelog = "https://github.com/meteor/meteor/releases/tag/release%2FMETEOR%40${version}";
     description = "Complete open source platform for building web and mobile apps in pure JavaScript";
     homepage = "https://www.meteor.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
