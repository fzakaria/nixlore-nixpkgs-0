From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: 0.6.0-unstable-2026-11-20 -> 0.5.8-unstable-2026-12-01
Date: Wed, 02 Dec 2026 03:21:59 +0000
Message-ID: <596394.patch.fb3e5ae86d86@nixpkgs.nixlore.dev>
In-Reply-To: <596394@nixpkgs.nixlore.dev>
References: <596394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596394/commits/fb3e5ae86d86170c8dc9686745a063017bd0371c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index c0a91ffa0c13..a39dd141edfa 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  version = "0.6.0-unstable-2026-11-20";
+  version = "0.5.8-unstable-2026-12-01";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "molybdenumsoftware";
     repo = "statix";
-    rev = "c31c2cb294a60de6eeb6ef6e15c814b0960b06cd";
-    hash = "sha256-Hy9iwiAPmIbuCOY6CwgOPIeFpyQGw35ky3IMF79UqEU=";
+    rev = "c0416c9418948a8531951d7aea68667848645cf6";
+    hash = "sha256-bDMX+0pJbW7iYpjxSqrkBU6dg1tFxvsDpo1htQlZx3I=";
   };
 
-  cargoHash = "sha256-VkxBhBv0GtRZ3YMctYBQ3194+HXukfdRv9bEqdvsFz8=";
+  cargoHash = "sha256-+2RAcjVlNFwEi+cZX1xpuTH8gV9BqmQ33ZY/5vLMiqg=";
 
   nativeCheckInputs = [ gitMinimal ];
 
