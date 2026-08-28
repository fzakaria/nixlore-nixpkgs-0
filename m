From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl-kafka: 0.18.0 -> 0.19.0
Date: Fri, 28 Aug 2026 23:29:58 +0000
Message-ID: <557550.patch.87a01a992d68@nixpkgs.nixlore.dev>
In-Reply-To: <557550@nixpkgs.nixlore.dev>
References: <557550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557550/commits/87a01a992d6862df18695b61ab66994ec00d4194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl-kafka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kc/kcl-kafka/package.nix b/pkgs/by-name/kc/kcl-kafka/package.nix
index cb7307a5f2f8..8040c58159b5 100644
--- a/pkgs/by-name/kc/kcl-kafka/package.nix
+++ b/pkgs/by-name/kc/kcl-kafka/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kcl-kafka";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "twmb";
     repo = "kcl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BCLwgDDVp3mqQEJnPt97nEbpaYmm8a7jzO45Vn2bUaQ=";
+    hash = "sha256-dZb0NiT7K6V7itG/G8Zazl29N9Um2j6sPYU70XPXLCc=";
   };
 
-  vendorHash = "sha256-FTh3YLfWL1L4WiRcaz5beS4/mHbtPEXG8V85VmSndWo=";
+  vendorHash = "sha256-u037xAngVhFe9MK+IVk85TNiZzqVzSNmuuI8sz/fya4=";
 
   subPackages = [ "." ];
 
