From: "evplus" <positiveev@noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gokrazy: 0-unstable-2024-09-27 0-unstable-2025-10-03
Date: Sun, 05 Oct 2025 17:43:21 +0000
Message-ID: <448912.patch.794db0741529@nixpkgs.nixlore.dev>
In-Reply-To: <448912@nixpkgs.nixlore.dev>
References: <448912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448912/commits/794db0741529ec74bb1eaa3fb532a948fc333715
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 5bf5b248c8b3..f0bcd8a3766c 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gokrazy";
-  version = "0-unstable-2024-09-27";
+  version = "0-unstable-2025-10-03";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "6bec690fe5cdabca7aeec52257118d4ff7d7b060";
-    hash = "sha256-EJ0qEsXhBssWUrzyhtL0So0Yaxzr843QNwoE0tppeuk=";
+    rev = "9a9519186b1b166c83808face703d256713017b7";
+    hash = "sha256-mKbk/02ZFWYmAIbwEY6Pol0XEEDPf7T7VP7PVZhkYPc=";
   };
 
-  vendorHash = "sha256-B/46VGCbLE/6LgW2wfKoHI9cyveE6hE/AfAZzIG5J+g=";
+  vendorHash = "sha256-nmLj8uYdaUC2CBlmj+kGbBCAicVyhDmG9GnILqzmtK0=";
 
   ldflags = [
     "-s"
