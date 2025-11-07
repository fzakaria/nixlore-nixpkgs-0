From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-flutter: 0-unstable-2023-03-22 -> 1.9.3-unstable-2023-03-22
Date: Fri, 07 Nov 2025 13:02:14 +0000
Message-ID: <459448.patch.b7bbae81a8fe@nixpkgs.nixlore.dev>
In-Reply-To: <459448@nixpkgs.nixlore.dev>
References: <459448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459448/commits/b7bbae81a8fee5a1863d3f21d359bb9ea2d0a6d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-flutter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-flutter/package.nix b/pkgs/by-name/co/coc-flutter/package.nix
index e720ed66bc48..1451c935e879 100644
--- a/pkgs/by-name/co/coc-flutter/package.nix
+++ b/pkgs/by-name/co/coc-flutter/package.nix
@@ -37,7 +37,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coc-flutter";
-  version = "0-unstable-2023-03-22";
+  version = "1.9.3-unstable-2023-03-22";
 
   src = fetchFromGitHub {
     owner = "iamcco";
