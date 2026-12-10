From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.8.4 -> 8.8.6
Date: Thu, 10 Dec 2026 12:14:26 +0000
Message-ID: <600320.patch.b81ee2fe46ad@nixpkgs.nixlore.dev>
In-Reply-To: <600320@nixpkgs.nixlore.dev>
References: <600320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600320/commits/b81ee2fe46ad8bf851ddc4b8e84b77b6a57823ce
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.8.6

diff: https://github.com/redis/redis/compare/8.8.4...8.8.6
---
 pkgs/by-name/re/redis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 7446d32a7839..4accc5cf9797 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.8.4";
+  version = "8.8.6";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-VKIBSFx5cwTQ+kiPih8FIbjqUjQjYEapnY+9wi+8wDE=";
+    hash = "sha256-24O5Prs/WV5OIrOoKSHAXYpMGj1usGpvT+Nn8was4x0=";
   };
 
   patches = lib.optional useSystemJemalloc (fetchpatch2 {
