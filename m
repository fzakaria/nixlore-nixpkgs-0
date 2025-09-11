From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] sdl3: remove zenity from buildInputs
Date: Thu, 11 Sep 2025 16:38:23 +0000
Message-ID: <442086.patch.de86b1d0f89c@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/de86b1d0f89cda4c9fa0feca433781f1e496c89d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/sdl3/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 7d107968f17b..b03ebd819ddd 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -156,8 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
       # thus, it also does not have to care about gtk integration,
       # so using ibusMinimal avoids an unnecessarily large closure here.
       ibusMinimal
-    ]
-    ++ lib.optional waylandSupport zenity;
+    ];
 
   cmakeFlags = [
     (lib.cmakeBool "SDL_ALSA" alsaSupport)
