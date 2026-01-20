From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: update maintainers
Date: Tue, 20 Jan 2026 23:48:26 +0000
Message-ID: <482124.patch.ea2744551d64@nixpkgs.nixlore.dev>
In-Reply-To: <482124@nixpkgs.nixlore.dev>
References: <482124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482124/commits/ea2744551d647c08ab16c8dd33ad6db9bd7efe36
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathematica/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mathematica/package.nix b/pkgs/by-name/ma/mathematica/package.nix
index 0e11ca609d8a..e0bdd7b0f1ce 100644
--- a/pkgs/by-name/ma/mathematica/package.nix
+++ b/pkgs/by-name/ma/mathematica/package.nix
@@ -77,6 +77,7 @@ callPackage ./generic.nix {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       rafaelrc
+      sandarukasa
     ];
     platforms = [ "x86_64-linux" ];
   };
