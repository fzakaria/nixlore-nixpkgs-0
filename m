From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2026-09-24 -> 2.0.0-unstable-2026-10-07
Date: Thu, 08 Oct 2026 09:02:27 +0000
Message-ID: <571659.patch.33505a71acf9@nixpkgs.nixlore.dev>
In-Reply-To: <571659@nixpkgs.nixlore.dev>
References: <571659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571659/commits/33505a71acf9ae8510724affe8bdc06c76ace051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index e9fe92f68808..3947ddcce155 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-09-24";
+  version = "2.0.0-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "f4609bfbfd53aaa9bb0ca70744df54ebf768fddf";
-    hash = "sha256-XgH2h4QaVjypAteR290PswTibNMUY9b5xYGM+rUr5mo=";
+    rev = "78b94e2115f60eb124df266d13eb2838da42c5b5";
+    hash = "sha256-qxvMXPXlEgJQ+XRrU0zNYD3oo+jvF8cSII23Xgo+8Is=";
   };
 
   buildInputs = [
