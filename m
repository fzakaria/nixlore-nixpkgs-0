From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debos: 1.1.7 -> 1.1.8
Date: Sat, 14 Nov 2026 10:17:33 +0000
Message-ID: <588056.patch.8033d022a0af@nixpkgs.nixlore.dev>
In-Reply-To: <588056@nixpkgs.nixlore.dev>
References: <588056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588056/commits/8033d022a0afea4bc10813e0cb8faf6401d21b0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/debos/package.nix b/pkgs/by-name/de/debos/package.nix
index 5e3922caaac6..4209e66a1916 100644
--- a/pkgs/by-name/de/debos/package.nix
+++ b/pkgs/by-name/de/debos/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "debos";
-  version = "1.1.7";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "go-debos";
     repo = "debos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bu0rLrRp1oeWSMm78DhNM6MsBeG+vAkoRbbqKTThD/8=";
+    hash = "sha256-eO+H5zf4oYk7MhgnuDyG3L8vjD79orS7SiSXOXdg6+0=";
   };
 
-  vendorHash = "sha256-+3PAqCOFtR8HC4uNNxH1cKk/qkD13zuydTsZte1mQ+c=";
+  vendorHash = "sha256-E6BhKCwhaEN0qkJ8hLXb/rUoceypMGN3cg5qKNoNAa8=";
 
   nativeBuildInputs = [
     dpkg
