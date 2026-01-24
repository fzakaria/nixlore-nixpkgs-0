From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] _7kaa: fix build with strictDeps
Date: Sat, 24 Jan 2026 19:38:13 +0000
Message-ID: <483445.patch.2399554e9d59@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/2399554e9d59e239f0f04caa6e346db5ca9993a5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7kaa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
index cad0e77f4535..66061c8ced3c 100644
--- a/pkgs/by-name/_7/_7kaa/package.nix
+++ b/pkgs/by-name/_7/_7kaa/package.nix
@@ -51,12 +51,12 @@ gccStdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     autoconf-archive
     pkg-config
+    SDL2
   ];
 
   buildInputs = [
     openal
     enet
-    SDL2
     curl
     gettext
     libiconv
