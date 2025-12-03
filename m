From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ytui-music: remove unused finalAttrs
Date: Wed, 03 Dec 2025 09:47:19 +0000
Message-ID: <467421.patch.55de0972d421@nixpkgs.nixlore.dev>
In-Reply-To: <467421@nixpkgs.nixlore.dev>
References: <467421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467421/commits/55de0972d4210583153f983e6cef03466c55e333
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove this since a078decbd4b49e1a515e3289b9a5e7e40d375a57

(cherry picked from commit e4e8a84ed1d6380d997791090ea1ea3f260abd3b)
---
 pkgs/by-name/yt/ytui-music/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index 2eddf21feccc..d2c45c10e931 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -13,7 +13,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage {
   pname = "ytui-music";
   version = "2.0.0-rc1-unstable-2025-03-03";
 
@@ -92,4 +92,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # This issue may be related to: https://github.com/NixOS/nixpkgs/issues/394972
     # broken = stdenv.hostPlatform.isDarwin;
   };
-})
+}
