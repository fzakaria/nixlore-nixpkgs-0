From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdl3: enable structuredAttrs
Date: Tue, 01 Dec 2026 11:28:08 +0000
Message-ID: <596066.patch.93dbf6276cc8@nixpkgs.nixlore.dev>
In-Reply-To: <596066@nixpkgs.nixlore.dev>
References: <596066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596066/commits/93dbf6276cc80fe5aad491e7effbe545b79c9404
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index be96ce27d666..8c51d6daf940 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -270,6 +270,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Cross-platform development library";
     homepage = "https://libsdl.org";
