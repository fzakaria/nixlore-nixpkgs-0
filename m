From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hamlib_4: 4.7.1 -> 4.7.2
Date: Fri, 18 Sep 2026 16:12:03 +0000
Message-ID: <564641.patch.efdce6eb986e@nixpkgs.nixlore.dev>
In-Reply-To: <564641@nixpkgs.nixlore.dev>
References: <564641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564641/commits/efdce6eb986e28cd8b59ff2dc67fff4b97763737
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 370f7e5169e286472bde62dde7c028179d77cce3)
---
 pkgs/by-name/ha/hamlib_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
index 002afe022247..27d07cf1fbdd 100644
--- a/pkgs/by-name/ha/hamlib_4/package.nix
+++ b/pkgs/by-name/ha/hamlib_4/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hamlib";
-  version = "4.7.1";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "Hamlib";
     repo = "Hamlib";
     tag = finalAttrs.version;
-    hash = "sha256-nI8gDACxlci2Q9V2W4D1DYDUL74JwlCs+qyyNkXOPu4=";
+    hash = "sha256-t1GgCYH+AJE5UZKQu+9uqx7fJDv4zuT0OzWxicZFfdQ=";
   };
 
   strictDeps = true;
