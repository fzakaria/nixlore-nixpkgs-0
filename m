From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius-go: 1.7.6 -> 1.7.9
Date: Sun, 06 Dec 2026 02:01:32 +0000
Message-ID: <598170.patch.a46a90f720a5@nixpkgs.nixlore.dev>
In-Reply-To: <598170@nixpkgs.nixlore.dev>
References: <598170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598170/commits/a46a90f720a503f6d396a1c6c978fc054a301ebd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julius-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/julius-go/package.nix b/pkgs/by-name/ju/julius-go/package.nix
index 69de9be2e19d..11a55700ffc9 100644
--- a/pkgs/by-name/ju/julius-go/package.nix
+++ b/pkgs/by-name/ju/julius-go/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "julius-go";
-  version = "1.7.6";
+  version = "1.7.9";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "praetorian-inc";
     repo = "julius";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uqpm5MBlPFHzYO4OtTkv3RisHi0GLow9i7+xPb1Z/Pc=";
+    hash = "sha256-qhWna+0RK+NrTePN+SWj2p7T80/8DisY/HNNYaVoKTY=";
   };
 
   vendorHash = "sha256-SQCt/bxG8/ejAkosNaJ3mYIpK0bHhSUo6n5BK10upQc=";
