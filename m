From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa-notify: 1.6.3 -> 1.7.0
Date: Thu, 10 Dec 2026 22:24:02 +0000
Message-ID: <600528.patch.2e3d627dcd01@nixpkgs.nixlore.dev>
In-Reply-To: <600528@nixpkgs.nixlore.dev>
References: <600528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600528/commits/2e3d627dcd01315ac8b7d28e24b48eb2eddb0af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pa-notify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
index f6cdd2cee44d..e208520731ed 100644
--- a/pkgs/by-name/pa/pa-notify/package.nix
+++ b/pkgs/by-name/pa/pa-notify/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pa-notify";
-  version = "1.6.3";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "ikrivosheev";
     repo = "pa-notify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gFF4DdQc/B6RyPe8M3p9gL/cdjF9gv2Lvn7Wpy0KwFk=";
+    hash = "sha256-pVZtOjOemM3SQHCrO/F28xsI2ErAsmTxTWgdzIGbLvc=";
   };
 
   nativeBuildInputs = [
