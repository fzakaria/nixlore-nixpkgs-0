From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipu6-camera-hal: fix version
Date: Wed, 09 Sep 2026 16:13:15 +0000
Message-ID: <561648.patch.9ba2456513b9@nixpkgs.nixlore.dev>
In-Reply-To: <561648@nixpkgs.nixlore.dev>
References: <561648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561648/commits/9ba2456513b90b44aed72fd32714aad98d678b20
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipu6-camera-hal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipu6-camera-hal/package.nix b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
index a6dd7954f4f1..b88c5f268d3c 100644
--- a/pkgs/by-name/ip/ipu6-camera-hal/package.nix
+++ b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "${ipuVersion}-camera-hal";
-  version = "unstable-2025-06-27";
+  version = "0-unstable-2025-06-27";
 
   src = fetchFromGitHub {
     owner = "intel";
