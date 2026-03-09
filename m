From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiwix: 2.4.1 -> 2.5.1
Date: Mon, 09 Mar 2026 20:25:30 +0000
Message-ID: <498344.patch.35976776f52f@nixpkgs.nixlore.dev>
In-Reply-To: <498344@nixpkgs.nixlore.dev>
References: <498344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498344/commits/35976776f52f315620ced1f0350b0cb5ef28bc16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiwix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kiwix/package.nix b/pkgs/by-name/ki/kiwix/package.nix
index 4f533852df27..03b9e0ab4710 100644
--- a/pkgs/by-name/ki/kiwix/package.nix
+++ b/pkgs/by-name/ki/kiwix/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "kiwix";
-  version = "2.4.1";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "kiwix";
     repo = "kiwix-desktop";
     rev = version;
-    hash = "sha256-B3RcYr/b8pZTJV35BWuqmWbq+C2WkkcwBR0oNaUXPRw=";
+    hash = "sha256-oF2bXmb6oBXNUj91WtuDTWGrwB5JCuzBtuhfDBHIIKA=";
   };
 
   patches = [
