From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-web-server: 2.44.1 -> 2.44.2
Date: Thu, 12 Nov 2026 14:25:20 +0000
Message-ID: <587213.patch.63ae071c9281@nixpkgs.nixlore.dev>
In-Reply-To: <587213@nixpkgs.nixlore.dev>
References: <587213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587213/commits/63ae071c92812d9cb7b6cbc16d98a4faa88d7742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/static-web-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index 1ec77df1729b..9c1ff9afbfed 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "static-web-server";
-  version = "2.44.1";
+  version = "2.44.2";
 
   src = fetchFromGitHub {
     owner = "static-web-server";
     repo = "static-web-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cd362+zrXnLKxmV9XJBk6ZrfUUHWahT8oHlgpkYH7FE=";
+    hash = "sha256-jCIYDYB/6Kc+kksArEcHi3WmknqMiN7SRrdXlYQVewY=";
   };
 
-  cargoHash = "sha256-ilWyC0YuvTA1wzxbQWQ3l4T+3ojblMSelPlIG1xVArY=";
+  cargoHash = "sha256-+JRqpgNk53aITS1hEMnmSIet1Lga3rUBK5IQbAyuNZg=";
 
   nativeBuildInputs = [ pkg-config ];
 
