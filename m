From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbyak: 7.44 -> 7.45
Date: Thu, 19 Nov 2026 13:24:20 +0000
Message-ID: <590467.patch.cb1f5d11451a@nixpkgs.nixlore.dev>
In-Reply-To: <590467@nixpkgs.nixlore.dev>
References: <590467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590467/commits/cb1f5d11451add02068989043638ce6980f97c2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbyak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
index d01fc1d567d3..251b2cb792af 100644
--- a/pkgs/by-name/xb/xbyak/package.nix
+++ b/pkgs/by-name/xb/xbyak/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbyak";
-  version = "7.44";
+  version = "7.45";
 
   src = fetchFromGitHub {
     owner = "herumi";
     repo = "xbyak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-APxMWLP88Q6WP0J0OElaiJETeMBNRjNOWbNOJnN5wQc=";
+    hash = "sha256-a7N6pV0YKVT2O17Kfd7xZcT435zg+fp7CKT5AE8b4wA=";
   };
 
   nativeBuildInputs = [ cmake ];
