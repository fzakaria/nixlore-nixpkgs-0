From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbiton: 2.75.0 -> 2.75.1
Date: Wed, 09 Dec 2026 19:32:49 +0000
Message-ID: <599992.patch.e3ff08dd4ada@nixpkgs.nixlore.dev>
In-Reply-To: <599992@nixpkgs.nixlore.dev>
References: <599992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599992/commits/e3ff08dd4adadd5152bb7bbd200f1c5e566e4253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbiton/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orbiton/package.nix b/pkgs/by-name/or/orbiton/package.nix
index 8207da97ddc8..ec9283fe7683 100644
--- a/pkgs/by-name/or/orbiton/package.nix
+++ b/pkgs/by-name/or/orbiton/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule rec {
   pname = "orbiton";
-  version = "2.75.0";
+  version = "2.75.1";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "orbiton";
     tag = "v${version}";
-    hash = "sha256-qJL/ifYlm2LCy68FRr5m1fvIlkKLyBef6FWY1d54+4k=";
+    hash = "sha256-AEV81p0/SADoKcP1xJ0fkU+BC2Rb2BbrOtozPBLZEQA=";
   };
 
   vendorHash = null;
