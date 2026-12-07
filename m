From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-clangd: 0-unstable-2026-11-01 -> 0-unstable-2026-12-01
Date: Mon, 07 Dec 2026 09:40:13 +0000
Message-ID: <598681.patch.6cf3c2e8452a@nixpkgs.nixlore.dev>
In-Reply-To: <598681@nixpkgs.nixlore.dev>
References: <598681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598681/commits/6cf3c2e8452a4aa8366e1649e85de7e2126e65b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-clangd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-clangd/package.nix b/pkgs/by-name/co/coc-clangd/package.nix
index e023eda4ddb8..29edb171dbc4 100644
--- a/pkgs/by-name/co/coc-clangd/package.nix
+++ b/pkgs/by-name/co/coc-clangd/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-clangd";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "clangd";
     repo = "coc-clangd";
-    rev = "0979607a8a166c8654033f9a6e10790a63286039";
-    hash = "sha256-JTg04IYwFORJjb953rO5muyH0+sNIFIQAjPGSIieojs=";
+    rev = "c923267424744bed7a124f847e463d926554e701";
+    hash = "sha256-T5RnOpSMyoF7eC3grCCjcCHn7TImu3BYNI0XnoFrNf8=";
   };
 
-  npmDepsHash = "sha256-3JmK+u9hjBnB3VrLaw+SQmAr/3qtap4EXYtwmRaTl2A=";
+  npmDepsHash = "sha256-aS7c0nRNuGJij8hx/7HqDh6g5P1NCjjwTTh6qOfRr7E=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
