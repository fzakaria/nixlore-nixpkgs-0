From: "Freya Murphy" <freya@freyacat.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unofficial-homestuck-collection: 2.8.0 -> 2.8.1
Date: Tue, 21 Apr 2026 00:51:21 +0000
Message-ID: <511934.patch.3e317113b5b1@nixpkgs.nixlore.dev>
In-Reply-To: <511934@nixpkgs.nixlore.dev>
References: <511934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511934/commits/3e317113b5b1c2ac59491b08ac3e3c40e958186f
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unofficial-homestuck-collection/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
index a791d7313f37..4fc7ebe39741 100644
--- a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
+++ b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unofficial-homestuck-collection";
-  version = "2.8.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "GiovanH";
     repo = "unofficial-homestuck-collection";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHVyg0QIjxPGXf9HsrquV6z6iRCSnw4nHxd+zhNS8H4=";
+    hash = "sha256-xG7pFJnQLsJDsC8e7PJ2lDWsN4p1NtqIgfwnpHBA0Yk=";
   };
 
   patches = [
