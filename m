From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txm: 0.1.4 -> 0.1.5
Date: Thu, 23 Jul 2026 04:17:19 +0000
Message-ID: <544764.patch.b60f0d29119e@nixpkgs.nixlore.dev>
In-Reply-To: <544764@nixpkgs.nixlore.dev>
References: <544764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544764/commits/b60f0d29119e78b893149c5e86b5528523aa7156
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tx/txm/package.nix b/pkgs/by-name/tx/txm/package.nix
index 300cdec3a808..121a22203125 100644
--- a/pkgs/by-name/tx/txm/package.nix
+++ b/pkgs/by-name/tx/txm/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "txm";
-  version = "0.1.4";
+  version = "0.1.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "thatmagicalcat";
     repo = "txm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TV2vDQRH4KV+id7pPtG3Wjbfz/V60RS3wfIvKTP90iE=";
+    hash = "sha256-3UkxQDm0OJuCLx2pIsjynDrjIgBHRpwwEkjSQDmhOzY=";
   };
 
-  cargoHash = "sha256-ZGoIIPuDZUata7YmKOMCYcwc8Dlxo0s8W6eogK8qWsE=";
+  cargoHash = "sha256-tibIgVKntQQFOGdDT3DQkoWNTHlIPmDShZv10lKL/+w=";
 
   passthru.updateScript = nix-update-script { };
 
