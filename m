From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/38] php86Extensions.ioncube-loader: mark broken
Date: Sun, 04 Oct 2026 22:08:10 +0000
Message-ID: <570303.patch.b987f5fb4e27@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/b987f5fb4e27364f9f4a0036a1d1e6ceec153b7e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98403e0d71b65f70ad4073f3a2e782bdd4f4c219)
---
 pkgs/development/php-packages/ioncube-loader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/ioncube-loader/default.nix b/pkgs/development/php-packages/ioncube-loader/default.nix
index 9b15f880223d..fba889ed8f1c 100644
--- a/pkgs/development/php-packages/ioncube-loader/default.nix
+++ b/pkgs/development/php-packages/ioncube-loader/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation {
     homepage = "https://www.ioncube.com";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.unfree;
+    broken = lib.versionAtLeast php.version "8.6";
     maintainers = with lib.maintainers; [ neverbehave ];
     platforms = [
       "x86_64-linux"
