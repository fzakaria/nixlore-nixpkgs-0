From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpp: 2.7.2.2 -> 2.7.2.3
Date: Wed, 31 Dec 2025 10:39:37 +0000
Message-ID: <475555.patch.03155a74c4f0@nixpkgs.nixlore.dev>
In-Reply-To: <475555@nixpkgs.nixlore.dev>
References: <475555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475555/commits/03155a74c4f027f82c5c831d68e9f27321dfcdaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d60fb9a25e2291b329e359eb491ea291a23bbdec)
---
 pkgs/by-name/mc/mcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcpp/package.nix b/pkgs/by-name/mc/mcpp/package.nix
index 5141f375d4e7..a7f1028cd5af 100644
--- a/pkgs/by-name/mc/mcpp/package.nix
+++ b/pkgs/by-name/mc/mcpp/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mcpp";
-  version = "2.7.2.2";
+  version = "2.7.2.3";
 
   src = fetchFromGitHub {
     owner = "museoa";
     repo = "mcpp";
     rev = finalAttrs.version;
-    hash = "sha256-wz225bhBF0lFerOAhl8Rwmw8ItHd9BXQceweD9BqvEQ=";
+    hash = "sha256-g+dqyC9Aik9vxqmixRKzV5GCLiw2tk8mJDHJ/HyiHKw=";
   };
 
   env = lib.optionalAttrs stdenv.cc.isGNU {
