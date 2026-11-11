From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libopenshot-audio: 1.0.1 -> 1.0.2
Date: Wed, 11 Nov 2026 14:34:51 +0000
Message-ID: <586749.patch.3e68da66c4a4@nixpkgs.nixlore.dev>
In-Reply-To: <586749@nixpkgs.nixlore.dev>
References: <586749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586749/commits/3e68da66c4a440cd3eed345c46754e3527618b81
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OpenShot/libopenshot-audio/releases/tag/v1.0.2

libopenshot 1.1.1 requires at least this version.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/li/libopenshot-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libopenshot-audio/package.nix b/pkgs/by-name/li/libopenshot-audio/package.nix
index e8270eedb7d4..61a5dcb57477 100644
--- a/pkgs/by-name/li/libopenshot-audio/package.nix
+++ b/pkgs/by-name/li/libopenshot-audio/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot-audio";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "OpenShot";
     repo = "libopenshot-audio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t7yj9iVS0y5zO/1Fu7QYO8pEPyCz5uZhrm3A/SfzKzA=";
+    hash = "sha256-okZkMqwzQLM6VALgmIlkJgbAKA9QyWuswLJHCi7JYMs=";
   };
 
   nativeBuildInputs = [
