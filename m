From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncterm: 1.6 -> 1.8
Date: Sun, 12 Oct 2025 12:37:34 +0000
Message-ID: <451330.patch.67ff13a36e03@nixpkgs.nixlore.dev>
In-Reply-To: <451330@nixpkgs.nixlore.dev>
References: <451330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451330/commits/67ff13a36e03faf059e0f36f5b181023957a3744
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncterm/package.nix b/pkgs/by-name/sy/syncterm/package.nix
index 1f85ae6b7bd4..ffc182bba4b7 100644
--- a/pkgs/by-name/sy/syncterm/package.nix
+++ b/pkgs/by-name/sy/syncterm/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syncterm";
-  version = "1.6";
+  version = "1.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/syncterm/syncterm-${finalAttrs.version}-src.tgz";
-    hash = "sha256-eeOuQ9OfmKWSJo/0AJQJTaYqpYe1uSXmt0WdZqXRHUk=";
+    hash = "sha256-fjKr3/UfFR7XC8w04NF/eDL0d9LoC+mvWazTGQi7xLg=";
   };
 
   # We can't use sourceRoot, as the cherry-picked patches apply to files outside of it.
