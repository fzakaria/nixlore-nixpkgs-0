From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] sdl2-compat: enable strictDeps
Date: Mon, 09 Nov 2026 16:53:21 +0000
Message-ID: <585575.patch.795840eb88d3@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/795840eb88d35ae354687d12dc2592cd94ecce76
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 4e202cc5c906..0fbddde5f9fc 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ libGL ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
