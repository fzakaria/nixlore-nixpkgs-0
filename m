From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqb: fix sources hash
Date: Fri, 23 Jan 2026 11:23:48 +0000
Message-ID: <483038.patch.f23c69d39633@nixpkgs.nixlore.dev>
In-Reply-To: <483038@nixpkgs.nixlore.dev>
References: <483038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483038/commits/f23c69d39633909eef2fc9da52938946baaa468c
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the archive with sources has changed on github and now custom cache builders fail with hash mismatch error.
---
 pkgs/by-name/li/libqb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 0badad4cc9eb..f5f3019560c8 100644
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
