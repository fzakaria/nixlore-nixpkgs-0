From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] payload-dumper-go: 2.0.0 -> 2.1.0
Date: Sat, 07 Nov 2026 16:20:23 +0000
Message-ID: <584557.patch.77d38a02e06a@nixpkgs.nixlore.dev>
In-Reply-To: <584557@nixpkgs.nixlore.dev>
References: <584557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584557/commits/77d38a02e06afd276a1e6cc1016bf03afd739059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payload-dumper-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/payload-dumper-go/package.nix b/pkgs/by-name/pa/payload-dumper-go/package.nix
index 20209a45e223..db3833dfa93f 100644
--- a/pkgs/by-name/pa/payload-dumper-go/package.nix
+++ b/pkgs/by-name/pa/payload-dumper-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "payload-dumper-go";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "ssut";
     repo = "payload-dumper-go";
     tag = finalAttrs.version;
-    hash = "sha256-A9WVPn/MeLTt1ySmN8Xge/Ye8BDhtETJstxB6mI5FFU=";
+    hash = "sha256-aCrYngtUhjNvjlPplCGwbZVRKxsuFy+xuGVnb/ShGnQ=";
   };
 
-  vendorHash = "sha256-hjVgIVOwci1IXaV+0AHgB36pMSgQsYi3A+9NIMsSz54=";
+  vendorHash = "sha256-RVY686QB9EdPMiu3+QiJeSSVFqpvEL2tREuwKKAjoQQ=";
 
   buildInputs = [ xz ];
 
