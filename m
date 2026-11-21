From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: 0-unstable-2026-11-05 -> 0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 03:59:43 +0000
Message-ID: <591143.patch.f4314364ded3@nixpkgs.nixlore.dev>
In-Reply-To: <591143@nixpkgs.nixlore.dev>
References: <591143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591143/commits/f4314364ded308e363f5cbf663d9c6f138677503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanilla-wiiu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index 385de6f582ad..36ab8b3154ef 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation {
   pname = "vanilla-wiiu";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "vanilla-wiiu";
     repo = "vanilla";
-    rev = "2e796b45df5ff2744caad813d7149096c7588f20";
-    hash = "sha256-QflNiUcJ7yAHmu9X4NZYvNYj209t21Ky5SIC/Y4kXvA=";
+    rev = "a2151e11c7384490ab5ef64ee125ca98c5ef106f";
+    hash = "sha256-tQvAsHo+QD3iy+cnrWu0x8abi6NYglNOU9n0j65SCAI=";
   };
 
   strictDeps = true;
