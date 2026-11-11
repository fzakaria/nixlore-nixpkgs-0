From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-10-26T00-00-00Z -> 2026-11-09T00-00-00Z
Date: Wed, 11 Nov 2026 23:00:03 +0000
Message-ID: <586955.patch.4346927efb32@nixpkgs.nixlore.dev>
In-Reply-To: <586955@nixpkgs.nixlore.dev>
References: <586955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586955/commits/4346927efb327390a611a51489f33dd22bdb13b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index 4cfa8ce18dc9..634e1a753f99 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -36,16 +36,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-10-26T00-00-00Z";
+  version = "2026-11-09T00-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "silo";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-uIQEF5vufhCfxQNRwZrAplfek4i5PyryxCtxUEInfn4=";
+    hash = "sha256-F5/9b/UbXPJICLs9zy7JtxeKrcfLfTvWCtbMPcyG0Kg=";
   };
 
-  vendorHash = "sha256-JUVVSCqVQnX6Ud4YjokZMLA/btiPBK/CxCmZHSr+5vA=";
+  vendorHash = "sha256-JeBgWsKxnGElVtngnlf2eo7U7sQ+RMb/EjvkE+6n6v0=";
 
   subPackages = [ "." ];
 
