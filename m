From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rayfish: 0.2.0 -> 0.3.0
Date: Sat, 11 Jul 2026 14:48:12 +0000
Message-ID: <540771.patch.7da78d9826fe@nixpkgs.nixlore.dev>
In-Reply-To: <540771@nixpkgs.nixlore.dev>
References: <540771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540771/commits/7da78d9826fe7882900be0fe1f1e9f0f92acc4a9
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayfish/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
index 446685b33ca2..a563a43c8846 100644
--- a/pkgs/by-name/ra/rayfish/package.nix
+++ b/pkgs/by-name/ra/rayfish/package.nix
@@ -7,17 +7,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayfish";
-  version = "0.2.0";
+  version = "0.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rayfish";
     repo = "rayfish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y9XQt6HhGWXI7Uwpw4TjqMavqEE/+pa0gEhQ0Gh/SqM=";
+    hash = "sha256-YIkx0Vlc620x9SS1tFdJMF1RRXTebgSMxa9p7PfdrvM=";
   };
 
-  cargoHash = "sha256-mh4lGbI3GUH32vf0FwVqyh737gCM7nEphQJr1rQed48=";
+  cargoHash = "sha256-l5hH/r8bScDCbcB8nIMlcVlfa+0P4Z9v3yXtdZ2Zj+g=";
+
+  __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
 
