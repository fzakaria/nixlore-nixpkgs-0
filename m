From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig: 6.26.0 -> 6.27.0
Date: Mon, 23 Nov 2026 07:20:58 +0000
Message-ID: <591993.patch.f690bd931037@nixpkgs.nixlore.dev>
In-Reply-To: <591993@nixpkgs.nixlore.dev>
References: <591993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591993/commits/f690bd931037793fdebfbecdc169018cab86a1e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
index 497364768aae..49a6e8334b48 100644
--- a/pkgs/by-name/xm/xmrig/package.nix
+++ b/pkgs/by-name/xm/xmrig/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmrig";
-  version = "6.26.0";
+  version = "6.27.0";
 
   src = fetchFromGitHub {
     owner = "xmrig";
     repo = "xmrig";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZJKayM1kTLCXlQqqfN3MbAKPShi5OYafOdDbsMa0QIs=";
+    hash = "sha256-IzucNWcwBYWakxF31ezh3aX/zwvGZ+SYicQUlap3KeE=";
   };
 
   patches = [
