From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] sdl3: remove zenity from buildInputs
Date: Thu, 16 Oct 2025 02:23:29 +0000
Message-ID: <452455.patch.b99ff22510dc@nixpkgs.nixlore.dev>
In-Reply-To: <452455@nixpkgs.nixlore.dev>
References: <452455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452455/commits/b99ff22510dc52cbafff65562ed35ffadd2f6b7c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 56852299a63c9781fbb96298d253f36ad5bbd25e)
---
 pkgs/by-name/sd/sdl3/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 5d852fa43202..bc61072675a9 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -150,8 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       # thus, it also does not have to care about gtk integration,
       # so using ibusMinimal avoids an unnecessarily large closure here.
       ibusMinimal
-    ]
-    ++ lib.optional waylandSupport zenity;
+    ];
 
   cmakeFlags = [
     (lib.cmakeBool "SDL_ALSA" alsaSupport)
