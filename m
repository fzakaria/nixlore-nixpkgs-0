From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emcee: 0.9.0 -> 0.9.1
Date: Wed, 25 Nov 2026 20:27:16 +0000
Message-ID: <593265.patch.a17a27d93888@nixpkgs.nixlore.dev>
In-Reply-To: <593265@nixpkgs.nixlore.dev>
References: <593265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593265/commits/a17a27d9388882e178fe58e15c6a4f084c956992
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emcee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
index d5485f7d3dce..4b9da894ea3a 100644
--- a/pkgs/by-name/em/emcee/package.nix
+++ b/pkgs/by-name/em/emcee/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "emcee";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "mattt";
     repo = "emcee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ShaKTfhDPkJ1Qw+DuaVWXodJtR7i8Blv8QMQr3QMkk8=";
+    hash = "sha256-pWoJrrCsQZAxlEPVAS0NxvHpwlohqvGyrA/+bDyASYI=";
   };
 
   vendorHash = "sha256-e8LPcKue7rhAh03uCRG0VTcwwyj3kDOBoeo3t7Hwvi0=";
