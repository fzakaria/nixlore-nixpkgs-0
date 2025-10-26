From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] boxfort: add sigmanificient to maintainers
Date: Sun, 26 Oct 2025 03:43:53 +0000
Message-ID: <455711.patch.4aa1aa86e234@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711/commits/4aa1aa86e2348b28608e831bf0d41fb620cab311
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index b9a3e9cee548..3a3a3edf6e6b 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Snaipe/BoxFort";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      sigmanificient
       thesola10
       Yumasi
     ];
