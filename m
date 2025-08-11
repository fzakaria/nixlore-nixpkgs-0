From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slock: 1.5 -> 1.6
Date: Mon, 11 Aug 2025 06:18:45 +0000
Message-ID: <432713.patch.3fcc2bed5c22@nixpkgs.nixlore.dev>
In-Reply-To: <432713@nixpkgs.nixlore.dev>
References: <432713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432713/commits/3fcc2bed5c221a9ad7c729bcd9cc133d68f5130e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/slock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 235b9fac71a6..58bf20db35c4 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slock";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchurl {
     url = "https://dl.suckless.org/tools/slock-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ruHj+/aid/tiWjg4BzuXm2SD57rKTOgvVt4f8ZLbDk0=";
+    hash = "sha256-Iz0iuPpl+9+KBTAoY+5bdo70JcV8iNEgWf8VEz68Dlw=";
   };
 
   buildInputs = [
