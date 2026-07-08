From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fast: 0-unstable-2026-07-01 -> 0-unstable-2026-07-08
Date: Wed, 08 Jul 2026 03:12:24 +0000
Message-ID: <539449.patch.8a0518244d07@nixpkgs.nixlore.dev>
In-Reply-To: <539449@nixpkgs.nixlore.dev>
References: <539449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539449/commits/8a0518244d07532f6e15f073b46ce5bf2ff0dd0e
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fast/package.nix b/pkgs/by-name/fa/fast/package.nix
index ed7bfbb7357d..ce855a668197 100644
--- a/pkgs/by-name/fa/fast/package.nix
+++ b/pkgs/by-name/fa/fast/package.nix
@@ -5,15 +5,15 @@
 }:
 buildGoModule {
   pname = "fast";
-  version = "0-unstable-2026-07-01";
+  version = "0-unstable-2026-07-08";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "maaslalani";
     repo = "fast";
-    rev = "26d8fc9c189ba748c68f8930af11dee5c2467f7e";
-    hash = "sha256-YeDx082+ySqzamo9UutFTXXkrb37nmqt3ZUNzUHShf4=";
+    rev = "67b965563bc80f35533ee033a5e4243a40a0b6a7";
+    hash = "sha256-1O80kvCndCHwnjsr9HwnWAZJADu7H8JfImyNUVMbDTA=";
   };
 
   vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
