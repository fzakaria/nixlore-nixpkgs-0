From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitex: 0.16.3 -> 0.16.4
Date: Sat, 10 Oct 2026 09:16:23 +0000
Message-ID: <572428.patch.7e91f23bb216@nixpkgs.nixlore.dev>
In-Reply-To: <572428@nixpkgs.nixlore.dev>
References: <572428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572428/commits/7e91f23bb2166a2109a0246434ff48736e9953f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitex/package.nix b/pkgs/by-name/ki/kitex/package.nix
index 7f7839220090..58ca4f914647 100644
--- a/pkgs/by-name/ki/kitex/package.nix
+++ b/pkgs/by-name/ki/kitex/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kitex";
-  version = "0.16.3";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "cloudwego";
     repo = "kitex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zikltrh2H1EzzZWIELleyOz7A1twvNECSJUlSGZWQMU=";
+    hash = "sha256-VfNN8k4+rjKyWASLKW4oPDOTpPjWR854s+R2ZGn4wB8=";
   };
 
-  vendorHash = "sha256-aKZvMS6dm8EqZgelZ4eCgM7dAob99rEJSURX/Lz2UyU=";
+  vendorHash = "sha256-E69Fc23Yc2pJdFcKL5USoZCFeIkBUcSaGVbZ4ohjTIQ=";
 
   subPackages = [ "tool/cmd/kitex" ];
 
