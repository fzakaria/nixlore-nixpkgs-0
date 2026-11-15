From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: 1.233.2 -> 1.234.1
Date: Sun, 15 Nov 2026 11:51:27 +0000
Message-ID: <588563.patch.8be01b5d20ae@nixpkgs.nixlore.dev>
In-Reply-To: <588563@nixpkgs.nixlore.dev>
References: <588563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588563/commits/8be01b5d20aeb92afed2f0287eb596fbb7c49578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index bd4e5f3179b9..e530c136791c 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.233.2";
+  version = "1.234.1";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cEgSN8ooWelJHAwsXNSqDHoF4n6qDJKEZMZ7L8HPxEo=";
+    hash = "sha256-y/ZKZv0RB4XDyCGPHEymx30x3KYEz+bL3gSx1Q9Iqew=";
   };
 
-  vendorHash = "sha256-MI/Vik+xfTb2lO9mxfw9NOF0u2i/MypBBznRLo1azAs=";
+  vendorHash = "sha256-09f8jN52q2Oc6FHErG8KDOYuy3y4QFZOn7+q1HP0gxc=";
 
   proxyVendor = true;
 
