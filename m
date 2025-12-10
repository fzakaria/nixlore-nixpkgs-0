From: "Ophestra" <contrib@gensokyo.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqb: fix hash
Date: Wed, 10 Dec 2025 21:49:20 +0000
Message-ID: <469725.patch.27786c0b3061@nixpkgs.nixlore.dev>
In-Reply-To: <469725@nixpkgs.nixlore.dev>
References: <469725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469725/commits/27786c0b3061dc7c15b5d2aba2c1f291771e1c3f
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream recreated the tag for some reason.
---
 pkgs/by-name/li/libqb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 07c42ad714c4..a3e84fae6694 100644
--- a/pkgs/by-name/li/libqb/package.nix
+++ b/pkgs/by-name/li/libqb/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "ClusterLabs";
     repo = "libqb";
     rev = "v${version}";
-    sha256 = "sha256-ZjxC7W4U8T68mZy/OvWj/e4W9pJIj2lVDoEjxXYr/G8=";
+    sha256 = "sha256-xCwENbo9ONsFNiutebsIRqjmvtUz+qnlytvvlCC4P78=";
   };
 
   patches = [
