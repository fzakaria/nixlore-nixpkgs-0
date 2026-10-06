From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaultwarden: 1.37.3 -> 1.37.4
Date: Tue, 06 Oct 2026 19:42:35 +0000
Message-ID: <570995.patch.1b435de507a7@nixpkgs.nixlore.dev>
In-Reply-To: <570995@nixpkgs.nixlore.dev>
References: <570995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570995/commits/1b435de507a78b6621a64dabaea13ed041f9b729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dani-garcia/vaultwarden/releases/tag/1.37.4
(cherry picked from commit 76d542701d88da0f8bb032fb3ff4ad79802288ea)
---
 pkgs/by-name/va/vaultwarden/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index b09f68e0ae78..f97999f2623d 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -20,16 +20,16 @@ in
 
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vaultwarden";
-  version = "1.37.3";
+  version = "1.37.4";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     tag = finalAttrs.version;
-    hash = "sha256-T2sTVsBCvsvgxjlTeBPSvA96mJ7TLYqLNvldCI73by0=";
+    hash = "sha256-zwcFtx08e5zl9TtHSPf5yyF83rRTbLF9TPfH+LU4+Ck=";
   };
 
-  cargoHash = "sha256-gUQxnGPo8jYTfG+Zsz8W35h8lkYDxI3mGnCdxNXYB4k=";
+  cargoHash = "sha256-xnqJwz0n/Ru+/lisbeUTeVXXT63E6c+91qSkAtl9tMw=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = finalAttrs.version;
