From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhx: 5.4 -> 5.5
Date: Sat, 31 Oct 2026 14:04:26 +0000
Message-ID: <581418.patch.7458e4820b7b@nixpkgs.nixlore.dev>
In-Reply-To: <581418@nixpkgs.nixlore.dev>
References: <581418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581418/commits/7458e4820b7b4f902b65bb551196e4dda48e46db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhx/package.nix b/pkgs/by-name/li/libhx/package.nix
index 88aa5071ae06..ba14db83c09b 100644
--- a/pkgs/by-name/li/libhx/package.nix
+++ b/pkgs/by-name/li/libhx/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhx";
-  version = "5.4";
+  version = "5.5";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
-    hash = "sha256-rM0J9IHjxgHsedFiCl6LA54JBHkwuHFYfoFp4j6b3Kw=";
+    hash = "sha256-P/npMEjQi81AVAIMjnPgGrm8bwJEWdCbWDuL3uPnRQs=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
