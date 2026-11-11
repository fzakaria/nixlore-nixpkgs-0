From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riotx: 1.15.2 -> 1.15.4
Date: Wed, 11 Nov 2026 17:55:13 +0000
Message-ID: <586828.patch.14a2b5741a76@nixpkgs.nixlore.dev>
In-Reply-To: <586828@nixpkgs.nixlore.dev>
References: <586828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586828/commits/14a2b5741a76555f01095b80d07c943941014f3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riotx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
index 905edc86e8b6..fb666fc1cdd5 100644
--- a/pkgs/by-name/ri/riotx/package.nix
+++ b/pkgs/by-name/ri/riotx/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "riotx";
-  version = "1.15.2";
+  version = "1.15.4";
 
   src = fetchzip {
     url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-${finalAttrs.version}.zip";
-    hash = "sha256-Ik7Dkx1EJCgxqzFkBZ1RsNhp3Yi4k+6RVM4Y0g+rc8c=";
+    hash = "sha256-heMA8tgW6QE2QSsT1lJkEfWTGLCj5Yr6xZg60egwxXQ=";
   };
 
   nativeBuildInputs = [
