From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sdl3: remove zenity from buildInputs
Date: Tue, 02 Sep 2025 17:34:45 +0000
Message-ID: <439652.patch.56852299a63c@nixpkgs.nixlore.dev>
In-Reply-To: <439652@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652/commits/56852299a63c9781fbb96298d253f36ad5bbd25e
X-GitHub-Login: marcin-serwin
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
