From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txm: 0.1.5 -> 0.1.6
Date: Fri, 28 Aug 2026 19:39:03 +0000
Message-ID: <557484.patch.54c56f6b44ad@nixpkgs.nixlore.dev>
In-Reply-To: <557484@nixpkgs.nixlore.dev>
References: <557484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557484/commits/54c56f6b44ad8644cced2079164bdc73599b47c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tx/txm/package.nix b/pkgs/by-name/tx/txm/package.nix
index 121a22203125..ac62059b36a0 100644
--- a/pkgs/by-name/tx/txm/package.nix
+++ b/pkgs/by-name/tx/txm/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "txm";
-  version = "0.1.5";
+  version = "0.1.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "thatmagicalcat";
     repo = "txm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3UkxQDm0OJuCLx2pIsjynDrjIgBHRpwwEkjSQDmhOzY=";
+    hash = "sha256-ZpR4uCjGP3GdMbwNTflQNReytPsJjfFw7OdU4P6bDTw=";
   };
 
-  cargoHash = "sha256-tibIgVKntQQFOGdDT3DQkoWNTHlIPmDShZv10lKL/+w=";
+  cargoHash = "sha256-G6C0Z1TMTjzXwbzpuimw6v7FOl2V+M1NjjcgEKPTKwA=";
 
   passthru.updateScript = nix-update-script { };
 
