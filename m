From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add qtimageformats
Date: Wed, 31 Dec 2025 00:50:01 +0000
Message-ID: <475454.patch.3c1651866b37@nixpkgs.nixlore.dev>
In-Reply-To: <475454@nixpkgs.nixlore.dev>
References: <475454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475454/commits/3c1651866b37dd04d543604ae7dcd0913268a416
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously missing and caused issues with rendering some
formats
---
 pkgs/by-name/pr/prismlauncher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3cf8eab66143..d75ffdca3114 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -64,6 +64,7 @@ symlinkJoin {
 
   buildInputs = [
     kdePackages.qtbase
+    kdePackages.qtimageformats
     kdePackages.qtsvg
   ]
   ++ lib.optional (
