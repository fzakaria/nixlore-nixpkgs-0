From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncterm: 1.6 -> 1.9
Date: Sun, 16 Aug 2026 20:59:06 +0000
Message-ID: <553436.patch.0afcc2cec677@nixpkgs.nixlore.dev>
In-Reply-To: <553436@nixpkgs.nixlore.dev>
References: <553436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553436/commits/0afcc2cec677f968249c27ef6ee0b796b6b9e0bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncterm/package.nix b/pkgs/by-name/sy/syncterm/package.nix
index 1f85ae6b7bd4..5f98faf7f0cc 100644
--- a/pkgs/by-name/sy/syncterm/package.nix
+++ b/pkgs/by-name/sy/syncterm/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syncterm";
-  version = "1.6";
+  version = "1.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/syncterm/syncterm-${finalAttrs.version}-src.tgz";
-    hash = "sha256-eeOuQ9OfmKWSJo/0AJQJTaYqpYe1uSXmt0WdZqXRHUk=";
+    hash = "sha256-HtFYy/21+4Y61tf6pX2BBx0t3rwdz9q8pLlj9y5KmAE=";
   };
 
   # We can't use sourceRoot, as the cherry-picked patches apply to files outside of it.
