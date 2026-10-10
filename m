From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-conduit: 0.10.14 -> 0.10.15
Date: Sat, 10 Oct 2026 03:20:34 +0000
Message-ID: <572335.patch.f19294baeb67@nixpkgs.nixlore.dev>
In-Reply-To: <572335@nixpkgs.nixlore.dev>
References: <572335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572335/commits/f19294baeb670c8b5d88fa55886e2d764fd643e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-conduit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index f03587fb25c7..ab8556ab79b5 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-conduit";
-  version = "0.10.14";
+  version = "0.10.15";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "conduit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A7Gryk1ZWDu751n3rBfv9HUTiokoGhBol/ve9mWwRjA=";
+    hash = "sha256-bwe7lycOvEt9YCkDIeHctHpl5KZbHnSvvLG9lFAHEXs=";
   };
 
-  cargoHash = "sha256-afYD2cR6VyFSa1M33ktuNcg2/r/Ag3HNKSz95gRCwuE=";
+  cargoHash = "sha256-9p8aC4pqxjuA+0EDlsv5QSwjU2QxE3mqu5ZwLpbZ2nY=";
 
   # Conduit enables rusqlite's bundled feature by default, but we'd rather use our copy of SQLite.
   preBuild = ''
