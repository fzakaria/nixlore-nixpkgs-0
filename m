From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jffi: 1.3.13 -> 1.3.15
Date: Wed, 17 Jun 2026 21:21:00 +0000
Message-ID: <532789.patch.f7a123ebc8bf@nixpkgs.nixlore.dev>
In-Reply-To: <532789@nixpkgs.nixlore.dev>
References: <532789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532789/commits/f7a123ebc8bfc1e5bb6ced26842ea761de3c04d7
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jffi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jffi/package.nix b/pkgs/by-name/jf/jffi/package.nix
index 0cddc9dec8a7..8e8b03cba33e 100644
--- a/pkgs/by-name/jf/jffi/package.nix
+++ b/pkgs/by-name/jf/jffi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jffi";
-  version = "1.3.13";
+  version = "1.3.15";
 
   src = fetchFromGitHub {
     owner = "jnr";
     repo = "jffi";
     rev = "jffi-${finalAttrs.version}";
-    hash = "sha256-aBQkkZyXZkaJc4sr/jHnIRaJYP116u4Jqsr9XXzfOBA=";
+    hash = "sha256-CW9tB8g/xR01RB1Fl80vWVeXke1eLjHp9mSkMy6O4G4=";
   };
 
   nativeBuildInputs = [
