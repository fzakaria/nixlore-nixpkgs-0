From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crab-hole: 0.1.12 -> 0.2.0
Date: Sun, 12 Apr 2026 20:42:01 +0000
Message-ID: <509370.patch.4925057a0c19@nixpkgs.nixlore.dev>
In-Reply-To: <509370@nixpkgs.nixlore.dev>
References: <509370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509370/commits/4925057a0c19760ce1697244501c575f015ce351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crab-hole/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
index 9ccae42ac2ab..f85a49de44ed 100644
--- a/pkgs/by-name/cr/crab-hole/package.nix
+++ b/pkgs/by-name/cr/crab-hole/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crab-hole";
-  version = "0.1.12";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "LuckyTurtleDev";
     repo = "crab-hole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HJQpzUdvjGhZnH5+qlgaekDpqSUmOhR30VPzg1lZIl0=";
+    hash = "sha256-Ss+jsYjM/hxTWMTDV7+o+C+tB8Wiz2UuIZcdxUAl+O0=";
   };
 
-  cargoHash = "sha256-eAVsursZ19H9xyuiClQmGcqh343JP5eKfBkxXrXlM3I=";
+  cargoHash = "sha256-v8uoP3qJbbeDAAiBHGGUKus+nv16rq2WOx1YeKlNgL8=";
 
   meta = {
     description = "Pi-Hole clone written in Rust using Hickory DNS";
