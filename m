From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ico: 1.0.6 -> 1.0.7
Date: Sun, 19 Apr 2026 09:41:06 +0000
Message-ID: <511334.patch.9e0febdf9ef4@nixpkgs.nixlore.dev>
In-Reply-To: <511334@nixpkgs.nixlore.dev>
References: <511334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511334/commits/9e0febdf9ef4cc9bc42e8c1f5ed8315b04556a9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ico/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/ico/package.nix b/pkgs/by-name/ic/ico/package.nix
index 50c55c513238..0cb5e59bc9da 100644
--- a/pkgs/by-name/ic/ico/package.nix
+++ b/pkgs/by-name/ic/ico/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ico";
-  version = "1.0.6";
+  version = "1.0.7";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/ico-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OPNp1DHnUygP3nD6SJzJTOIE+fjqvS9J/H0yr6afRAU=";
+    hash = "sha256-VqltZCnDh+VK7CO1IvVISH1duClgkvIbsom2eEUGmRU=";
   };
 
   strictDeps = true;
