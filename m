From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] aurulent-sans: fix description
Date: Mon, 18 May 2026 22:04:35 +0000
Message-ID: <521735.patch.6b8165ba6e53@nixpkgs.nixlore.dev>
In-Reply-To: <521735@nixpkgs.nixlore.dev>
References: <521735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521735/commits/6b8165ba6e53c03ce9cab0f2e13f939e09e27a38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurulent-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
index 1caec893c770..79012c350757 100644
--- a/pkgs/by-name/au/aurulent-sans/package.nix
+++ b/pkgs/by-name/au/aurulent-sans/package.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Aurulent Sans";
-    longDescription = "Aurulent Sans is a humanist sans serif intended to be used as an interface font.";
+    longDescription = "Aurulent Sans is a humanist sans serif intended to be used as an interface font";
     homepage = "http://delubrum.org/";
     maintainers = with lib.maintainers; [ deepfire ];
     license = lib.licenses.ofl;
