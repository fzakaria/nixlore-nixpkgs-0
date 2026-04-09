From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] kiwix: migrate from rev to tag
Date: Thu, 09 Apr 2026 16:40:57 +0000
Message-ID: <508358.patch.dac54ac90882@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/dac54ac908821ad4616cd616d71cc4079653c372
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiwix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kiwix/package.nix b/pkgs/by-name/ki/kiwix/package.nix
index 03b9e0ab4710..ae97ac0a91d6 100644
--- a/pkgs/by-name/ki/kiwix/package.nix
+++ b/pkgs/by-name/ki/kiwix/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "kiwix";
     repo = "kiwix-desktop";
-    rev = version;
+    tag = version;
     hash = "sha256-oF2bXmb6oBXNUj91WtuDTWGrwB5JCuzBtuhfDBHIIKA=";
   };
 
