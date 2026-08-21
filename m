From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piped: 0-unstable-2026-08-09 -> 0-unstable-2026-08-13
Date: Fri, 21 Aug 2026 06:23:38 +0000
Message-ID: <554939.patch.f9140164d656@nixpkgs.nixlore.dev>
In-Reply-To: <554939@nixpkgs.nixlore.dev>
References: <554939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554939/commits/f9140164d65613e89d83a958fad2490db5a6b26f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index a14333f7e5bf..343dd19e5939 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -12,13 +12,13 @@ let
 in
 buildNpmPackage rec {
   pname = "piped";
-  version = "0-unstable-2026-08-09";
+  version = "0-unstable-2026-08-13";
 
   src = fetchFromGitHub {
     owner = "TeamPiped";
     repo = "piped";
-    rev = "5ef4a0d0072753521cb7584075346623b8282402";
-    hash = "sha256-8vuanaSjspGkminCO2fTrGhecpoGgTcpEtl7YT2ZDYA=";
+    rev = "15f7e8a23b0f048e8110a449fa3720902ffed308";
+    hash = "sha256-zQqkF+MFDokN0DPBWfJfEhqaYzQkIGT/0ityYXMi5PM=";
   };
 
   nativeBuildInputs = [ pnpm ];
