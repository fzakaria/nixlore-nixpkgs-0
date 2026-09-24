From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpio: mark raboof as maintainer
Date: Thu, 24 Sep 2026 16:34:12 +0000
Message-ID: <566569.patch.069392e07b20@nixpkgs.nixlore.dev>
In-Reply-To: <566569@nixpkgs.nixlore.dev>
References: <566569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566569/commits/069392e07b2098e0f82a90fec9f9a00317ad899f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as the package is currently unmaintained
---
 pkgs/by-name/cp/cpio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cp/cpio/package.nix b/pkgs/by-name/cp/cpio/package.nix
index cf902f2ed079..e8d8c6221980 100644
--- a/pkgs/by-name/cp/cpio/package.nix
+++ b/pkgs/by-name/cp/cpio/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/cpio/";
     description = "Program to create or extract from cpio archives";
     license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ raboof ];
     platforms = lib.platforms.all;
     priority = 6; # resolves collision with gnutar's "libexec/rmt"
     mainProgram = "cpio";
