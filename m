From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-exploit-suggester: fix pname
Date: Wed, 15 Jul 2026 13:23:33 +0000
Message-ID: <542232.patch.b968df7e7e9f@nixpkgs.nixlore.dev>
In-Reply-To: <542232@nixpkgs.nixlore.dev>
References: <542232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542232/commits/b968df7e7e9f6dea6d66620e7798543ef62b821d
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the package name was inadvertently set to the source
revision, probably when manually bumping the version.
---
 pkgs/by-name/li/linux-exploit-suggester/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-exploit-suggester/package.nix b/pkgs/by-name/li/linux-exploit-suggester/package.nix
index 224d5ec39740..5d4dc62fe782 100644
--- a/pkgs/by-name/li/linux-exploit-suggester/package.nix
+++ b/pkgs/by-name/li/linux-exploit-suggester/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  pname = "937cf955501fe7da85994c98f0ca6151194e7c1d";
+  pname = "linux-exploit-suggester";
   version = "1.2-unstable-2026-03-20";
 
   src = fetchFromGitHub {
