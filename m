From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fast: 0-unstable-2026-07-08 -> 0.1.0
Date: Wed, 08 Jul 2026 03:12:25 +0000
Message-ID: <539449.patch.36e01a3c1239@nixpkgs.nixlore.dev>
In-Reply-To: <539449@nixpkgs.nixlore.dev>
References: <539449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539449/commits/36e01a3c12394f32fdc94832c81c0885b267e109
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fast/package.nix b/pkgs/by-name/fa/fast/package.nix
index ce855a668197..61f77ee46591 100644
--- a/pkgs/by-name/fa/fast/package.nix
+++ b/pkgs/by-name/fa/fast/package.nix
@@ -3,17 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-buildGoModule {
+buildGoModule rec {
   pname = "fast";
-  version = "0-unstable-2026-07-08";
+  version = "0.1.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "maaslalani";
     repo = "fast";
-    rev = "67b965563bc80f35533ee033a5e4243a40a0b6a7";
-    hash = "sha256-1O80kvCndCHwnjsr9HwnWAZJADu7H8JfImyNUVMbDTA=";
+    tag = "v${version}";
+    hash = "sha256-/Li5AAuuHkVqJzmh38g5CPQXWj4RY0TRwvtjlpydosg=";
   };
 
   vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
