From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: remove maintainer delafthi
Date: Sat, 08 Nov 2025 19:28:00 +0000
Message-ID: <459848.patch.9477be20e1b1@nixpkgs.nixlore.dev>
In-Reply-To: <459848@nixpkgs.nixlore.dev>
References: <459848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459848/commits/9477be20e1b1963c347cd2c44b03190a4099cd0a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mods/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index da9250260f89..34d96d91b44e 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -77,7 +77,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       dit7ya
       caarlos0
-      delafthi
     ];
     mainProgram = "mods";
   };
