From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libhx: 5.5 -> 5.6
Date: Mon, 23 Nov 2026 02:19:41 +0000
Message-ID: <591941.patch.b80307c7d7f8@nixpkgs.nixlore.dev>
In-Reply-To: <591941@nixpkgs.nixlore.dev>
References: <591941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591941/commits/b80307c7d7f8ccb2fc10ac3cd22accb2f35a8350
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhx/package.nix b/pkgs/by-name/li/libhx/package.nix
index ba14db83c09b..24abbf4facf9 100644
--- a/pkgs/by-name/li/libhx/package.nix
+++ b/pkgs/by-name/li/libhx/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhx";
-  version = "5.5";
+  version = "5.6";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
-    hash = "sha256-P/npMEjQi81AVAIMjnPgGrm8bwJEWdCbWDuL3uPnRQs=";
+    hash = "sha256-vFT19+gXf8lQVR7sqtwz/OKWCCWy9ab0aLn5ylKvwdI=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
