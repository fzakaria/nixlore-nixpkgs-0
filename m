From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] warpinator: 2.0.5 -> 2.0.6
Date: Sat, 14 Nov 2026 08:37:42 +0000
Message-ID: <588021.patch.04893ebf6375@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/04893ebf63755160ebd4f5e76534c36e628f962a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/warpinator/compare/2.0.5...2.0.6
---
 pkgs/by-name/wa/warpinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index fe83f550b13b..6dc78579c827 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "warpinator";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = finalAttrs.version;
-    hash = "sha256-txbQKsKGXusXKK6PY1qb8HZVjlAF0Qb+gWxlBWzhXU4=";
+    hash = "sha256-Z82q+UggN02R4Ix+9fMnJ2qJKCBwvRXToFaCsBbAVf8=";
   };
 
   nativeBuildInputs = [
