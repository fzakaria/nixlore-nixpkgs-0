From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxt-app: 1.52 -> 1.53
Date: Tue, 18 Aug 2026 13:27:24 +0000
Message-ID: <553919.patch.5cf633f0d4f0@nixpkgs.nixlore.dev>
In-Reply-To: <553919@nixpkgs.nixlore.dev>
References: <553919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553919/commits/5cf633f0d4f05b5e402b4d3541625737f71bbfe9
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mx/mxt-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mx/mxt-app/package.nix b/pkgs/by-name/mx/mxt-app/package.nix
index adaf1bda2bd9..29b1c3b8b2b1 100644
--- a/pkgs/by-name/mx/mxt-app/package.nix
+++ b/pkgs/by-name/mx/mxt-app/package.nix
@@ -7,14 +7,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.52";
+  version = "1.53";
   pname = "mxt-app";
 
   src = fetchFromGitHub {
     owner = "atmel-maxtouch";
     repo = "mxt-app";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-CW2iWkYuI0joTQJXt271XLO70Qq/Yg8eX9f56XnJht8=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-WvR4QT03hLCX3qq1dM20zuaYkwfSkqK6PGeC7gJOUU0=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line utility for Atmel maXTouch devices";
     homepage = "https://github.com/atmel-maxtouch/mxt-app";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.lukas-sgx ];
     platforms = lib.platforms.linux;
     mainProgram = "mxt-app";
   };
