From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenshot-audio: 1.0.2 -> 1.2.0
Date: Tue, 08 Dec 2026 04:40:24 +0000
Message-ID: <599064.patch.34a55d7c714e@nixpkgs.nixlore.dev>
In-Reply-To: <599064@nixpkgs.nixlore.dev>
References: <599064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599064/commits/34a55d7c714ed915bf1171feb1bbbd28071b9a0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenshot-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libopenshot-audio/package.nix b/pkgs/by-name/li/libopenshot-audio/package.nix
index 61a5dcb57477..e43dd0056deb 100644
--- a/pkgs/by-name/li/libopenshot-audio/package.nix
+++ b/pkgs/by-name/li/libopenshot-audio/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot-audio";
-  version = "1.0.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "OpenShot";
     repo = "libopenshot-audio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-okZkMqwzQLM6VALgmIlkJgbAKA9QyWuswLJHCi7JYMs=";
+    hash = "sha256-LZGiwbIvu8Uc6QksSHdyYAY47kEhCpraA+GzP9+dv4k=";
   };
 
   nativeBuildInputs = [
