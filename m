From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sad: 0.4.32 -> 0.4.33
Date: Mon, 02 Nov 2026 08:56:18 +0000
Message-ID: <582147.patch.abc3d35092cd@nixpkgs.nixlore.dev>
In-Reply-To: <582147@nixpkgs.nixlore.dev>
References: <582147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582147/commits/abc3d35092cd52a346e46708a5aee02c64086415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sad/package.nix b/pkgs/by-name/sa/sad/package.nix
index 65c4fa6abaa3..453d5f2e0258 100644
--- a/pkgs/by-name/sa/sad/package.nix
+++ b/pkgs/by-name/sa/sad/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sad";
-  version = "0.4.32";
+  version = "0.4.33";
 
   src = fetchFromGitHub {
     owner = "ms-jpq";
     repo = "sad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c5TYIVUrfKrVuyolVe7+EhiM/SOFNahz8X6F8WrKEa0=";
+    hash = "sha256-U5IP6QajaaWvhLHtAnI+sUI6i43MGSjDt1ghcGLP8LQ=";
   };
 
-  cargoHash = "sha256-hS66/bPRUpwmW/wSpZCq4kVKFkIhttsozIr3SCyZqQI=";
+  cargoHash = "sha256-ViAh9e58xlL9qvPnuJ5YqS3YzMmT26FqjCIKsR57qwA=";
 
   nativeBuildInputs = [ python3 ];
 
