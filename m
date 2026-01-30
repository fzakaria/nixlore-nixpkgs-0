From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] most: split man output
Date: Fri, 30 Jan 2026 13:12:01 +0000
Message-ID: <485320.patch.f90c9c65c88e@nixpkgs.nixlore.dev>
In-Reply-To: <485320@nixpkgs.nixlore.dev>
References: <485320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485320/commits/f90c9c65c88e37941715c14167a626403d650f9a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/most/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/most/package.nix b/pkgs/by-name/mo/most/package.nix
index 9eb6bb6d42d0..12f5d1cb2866 100644
--- a/pkgs/by-name/mo/most/package.nix
+++ b/pkgs/by-name/mo/most/package.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "man"
     "doc"
   ];
 
