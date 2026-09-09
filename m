From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmad: fix version
Date: Wed, 09 Sep 2026 16:05:10 +0000
Message-ID: <561642.patch.0860f8953642@nixpkgs.nixlore.dev>
In-Reply-To: <561642@nixpkgs.nixlore.dev>
References: <561642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561642/commits/0860f8953642cd03625fb0aa34ded7ed8f45a47b
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmad/package.nix b/pkgs/by-name/gm/gmad/package.nix
index 3ea8e2ae99f5..b47c6b6c762f 100644
--- a/pkgs/by-name/gm/gmad/package.nix
+++ b/pkgs/by-name/gm/gmad/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gmad";
-  version = "unstable-2020-02-24";
+  version = "0-unstable-2020-02-24";
 
   meta = {
     description = "Garry's Mod Addon Creator and Extractor";
