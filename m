From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add qtimageformats
Date: Thu, 01 Jan 2026 19:16:05 +0000
Message-ID: <475994.patch.f8fa2d6c8892@nixpkgs.nixlore.dev>
In-Reply-To: <475994@nixpkgs.nixlore.dev>
References: <475994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475994/commits/f8fa2d6c88922c4a20f28cfd0ec1b969e4b69ca4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was previously missing and caused issues with rendering some
formats

(cherry picked from commit 3c1651866b37dd04d543604ae7dcd0913268a416)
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
