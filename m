From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] typos: 1.52.2 -> 1.53.0
Date: Wed, 09 Dec 2026 16:42:37 +0000
Message-ID: <599916.patch.051d62718261@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/051d627182611c7ab5bef32802c98e5f9db54d4d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index ce258d8b320a..a02310c79249 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typos";
-  version = "1.52.2";
+  version = "1.53.0";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "typos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Esl98ZWK8bppTBpWsJ24DB4C+pjAfSLb1p+f5N9e8k=";
+    hash = "sha256-brEwzHO53L/v0hWup6APZmIIK0bBY5u4qfXXCVaVM7U=";
   };
 
-  cargoHash = "sha256-WwKhoGaa/lsJnt48quDB/Jen8EWdFJel0L3anykOVZs=";
+  cargoHash = "sha256-SK4XMI8EVgvyJPU0u3kT4quV/WlwZKA+zcKu6Bzy7mU=";
 
   passthru.updateScript = nix-update-script { };
 
