From: "VulpesDaemon" <vulpesdaemon7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update purpur to 26.3
Date: Sun, 01 Nov 2026 00:19:06 +0000
Message-ID: <581601.patch.1894b21bd615@nixpkgs.nixlore.dev>
In-Reply-To: <581601@nixpkgs.nixlore.dev>
References: <581601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581601/commits/1894b21bd615504116fc50f39e1deba7a3dd82ea
X-GitHub-Login: VulpesDaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purpur/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/purpur/package.nix b/pkgs/by-name/pu/purpur/package.nix
index 51fdcf6a53a2..fd4f06b3b9d9 100644
--- a/pkgs/by-name/pu/purpur/package.nix
+++ b/pkgs/by-name/pu/purpur/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "purpur";
-  version = "1.21.10r2535";
+  version = "26.3r2655";
 
   src = fetchurl {
     url = "https://api.purpurmc.org/v2/purpur/${
       builtins.replaceStrings [ "r" ] [ "/" ] finalAttrs.version
     }/download";
-    sha256 = "sha256-QVl4Nnewi2OVeC5hUMsoZGxw7ZiLeUjAngGqWl6Q9Ug=";
+    sha256 = "sha256-1feff23a8c060b51d8732814a429d0eb1d0cecd4dc8f934cb2b139dfc4e69e57=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
