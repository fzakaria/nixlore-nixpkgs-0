From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: 0-unstable-2026-10-05 -> 0-unstable-2026-10-09
Date: Sat, 17 Oct 2026 18:55:35 +0000
Message-ID: <575356.patch.6ffc598cd9ee@nixpkgs.nixlore.dev>
In-Reply-To: <575356@nixpkgs.nixlore.dev>
References: <575356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575356/commits/6ffc598cd9eee195790036e7917c00c7598a8f92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 8b4ccddf0612..bf01fe0aca75 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sif";
-  version = "0-unstable-2026-10-05";
+  version = "0-unstable-2026-10-09";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "89665d77a95c7cadb67c9814b05af735ce4d7f4e";
-    hash = "sha256-4r9NXeexcTBSuN9xmpHjadzPBuCsUPvMJyjGMxQG3/I=";
+    rev = "f98638f11dfbb76ea8f98e430c5580142504c0ee";
+    hash = "sha256-q1ws79Fe0Vzp/vt7kPE2hrtTKPr8PUDOXUQTm04gsxA=";
   };
 
-  vendorHash = "sha256-AS+nZSM0Fnv4vs08OMLCM8jZXeE9bH4Vj/V+sfpbqRE=";
+  vendorHash = "sha256-3TF9LNTDAjm81w7AMo0YZXN3FInFNw5T0ZMXGjk2cTQ=";
 
   subPackages = [ "cmd/sif" ];
 
