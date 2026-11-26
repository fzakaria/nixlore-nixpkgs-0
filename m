From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strfry: 1.0.4 -> 1.1.3
Date: Thu, 26 Nov 2026 10:53:47 +0000
Message-ID: <593557.patch.94ed66e31672@nixpkgs.nixlore.dev>
In-Reply-To: <593557@nixpkgs.nixlore.dev>
References: <593557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593557/commits/94ed66e31672fafd56db3ea824d6a7273fe13b1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 70d1a14b103e87f85d3814efe0faf7080d05b9cd)
---
 pkgs/by-name/st/strfry/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/strfry/package.nix b/pkgs/by-name/st/strfry/package.nix
index 2c3bd07f03d8..08fc5f77bec1 100644
--- a/pkgs/by-name/st/strfry/package.nix
+++ b/pkgs/by-name/st/strfry/package.nix
@@ -12,14 +12,14 @@
   zlib-ng,
   zstd,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "strfry";
-  version = "1.0.4";
+  version = "1.1.3";
   src = fetchFromGitHub {
     owner = "hoytech";
     repo = "strfry";
-    tag = "1.0.4";
-    hash = "sha256-2+kPUgyb9ZtC51EK66d3SX2zyqnS6lju2jkIhakcudg";
+    tag = finalAttrs.version;
+    hash = "sha256-27+m8snpT1LRRnOvykNxolvDDh1YXXEw1g0XcwXG3S4=";
     fetchSubmodules = true;
   };
 
@@ -63,4 +63,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ felixzieger ];
     platforms = lib.platforms.linux;
   };
-}
+})
