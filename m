From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mirth: update platform the rest of the forge references
Date: Mon, 09 Nov 2026 07:48:40 +0000
Message-ID: <585303.patch.144684e024ed@nixpkgs.nixlore.dev>
In-Reply-To: <585303@nixpkgs.nixlore.dev>
References: <585303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585303/commits/144684e024ed0452212473e1647d2cca2c42c8bf
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index 665c95c642cd..2286e0ce8447 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -111,10 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
       Mirth is inspired by Forth, Joy, Haskell, Lisp, and monoidal category theory.
       Mirth compiles to C99.
     '';
-    homepage = "https://git.sr.ht/~typeswitch/mirth";
+    homepage = "https://codeberg.org/typeswitch/mirth";
     license = lib.licenses.bsd0;
     mainProgram = "mirthc";
-    # https://git.sr.ht/~typeswitch/mirth/tree/main/item/src/mirth.h#L4-22
+    # https://codeberg.org/typeswitch/mirth/src/branch/main/src/mirth.h#L4-L22
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
