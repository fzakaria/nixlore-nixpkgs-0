From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitess: 24.0.3 -> 24.0.5
Date: Thu, 01 Oct 2026 18:42:07 +0000
Message-ID: <569124.patch.677ed48ec2e6@nixpkgs.nixlore.dev>
In-Reply-To: <569124@nixpkgs.nixlore.dev>
References: <569124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569124/commits/677ed48ec2e6fe4dfcab49e931c08dc9c90a85ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitess/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitess/package.nix b/pkgs/by-name/vi/vitess/package.nix
index a074c6f1386d..025ded9e9ed9 100644
--- a/pkgs/by-name/vi/vitess/package.nix
+++ b/pkgs/by-name/vi/vitess/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vitess";
-  version = "24.0.3";
+  version = "24.0.5";
 
   src = fetchFromGitHub {
     owner = "vitessio";
     repo = "vitess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uORRLos9ybCYmqdR0XM4TwtLr1pmVnbDLCvHkjtl4rE=";
+    hash = "sha256-fsF2twy/S+hNFgVwJy/jUmYZALQyRAbg4JPU86LSftg=";
   };
 
-  vendorHash = "sha256-S6hzgSIYJdTKFMFpNqYyWzcMGT4aSaWE6SfmOWB7NOM=";
+  vendorHash = "sha256-ZkdEr6SWvkCeTPkxzyVdnSKhyNTAx1hYjcVZVn591Pg=";
 
   buildInputs = [ sqlite ];
 
