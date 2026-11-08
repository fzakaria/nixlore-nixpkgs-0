From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanilla-wiiu: 0-unstable-2026-09-22 -> 0-unstable-2026-11-05
Date: Sun, 08 Nov 2026 21:46:34 +0000
Message-ID: <585134.patch.962c11b9ccb7@nixpkgs.nixlore.dev>
In-Reply-To: <585134@nixpkgs.nixlore.dev>
References: <585134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585134/commits/962c11b9ccb7dde20aea21829e409e923155c687
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanilla-wiiu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
index cc97307bc62e..385de6f582ad 100644
--- a/pkgs/by-name/va/vanilla-wiiu/package.nix
+++ b/pkgs/by-name/va/vanilla-wiiu/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation {
   pname = "vanilla-wiiu";
-  version = "0-unstable-2026-09-22";
+  version = "0-unstable-2026-11-05";
 
   src = fetchFromGitHub {
     owner = "vanilla-wiiu";
     repo = "vanilla";
-    rev = "786e70914ff5edcc6e989fcb237fb04f78eb3151";
-    hash = "sha256-Di825OVklNKZ4kH4hZh/htKuWJrGjIDcLPOtJ33rvok=";
+    rev = "2e796b45df5ff2744caad813d7149096c7588f20";
+    hash = "sha256-QflNiUcJ7yAHmu9X4NZYvNYj209t21Ky5SIC/Y4kXvA=";
   };
 
   strictDeps = true;
