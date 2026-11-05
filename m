From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos: 1.51.1 -> 1.52.0
Date: Thu, 05 Nov 2026 13:42:50 +0000
Message-ID: <583617.patch.c2dcc9e72527@nixpkgs.nixlore.dev>
In-Reply-To: <583617@nixpkgs.nixlore.dev>
References: <583617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583617/commits/c2dcc9e72527362a1df6f07b95d361a7098ae6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index 93301b0a2e84..2b50df7890c6 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typos";
-  version = "1.51.1";
+  version = "1.52.0";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "typos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Awj4gH7pmCm/4hv4gAyr92Q2y2IKUMjYbzsVkDy6hA=";
+    hash = "sha256-fzFXEtfkZVZTgcLeNcM2aFa22WL/KAmXUmelQdR95eY=";
   };
 
-  cargoHash = "sha256-eLOpe2VVj9ppfsehUDn0/zBHJVVggXsoilN0xDLSU3E=";
+  cargoHash = "sha256-WWt1B8WNiD7Q9UiZOA+oAfj3gI6fVuAhSpZ+wbl3ne4=";
 
   passthru.updateScript = nix-update-script { };
 
