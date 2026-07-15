From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamlib_4: 4.7.1 -> 4.7.2
Date: Wed, 15 Jul 2026 14:36:06 +0000
Message-ID: <542254.patch.370f7e5169e2@nixpkgs.nixlore.dev>
In-Reply-To: <542254@nixpkgs.nixlore.dev>
References: <542254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542254/commits/370f7e5169e286472bde62dde7c028179d77cce3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
