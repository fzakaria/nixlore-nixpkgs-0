From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.ioncube-loader: mark broken
Date: Tue, 06 Oct 2026 20:21:18 +0000
Message-ID: <571027.patch.98403e0d71b6@nixpkgs.nixlore.dev>
In-Reply-To: <571027@nixpkgs.nixlore.dev>
References: <571027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571027/commits/98403e0d71b65f70ad4073f3a2e782bdd4f4c219
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
