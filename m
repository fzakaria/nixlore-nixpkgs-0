From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnx: 2.0.1 -> 2.0.2
Date: Thu, 09 Jul 2026 06:11:10 +0000
Message-ID: <539833.patch.6e6c9a57b992@nixpkgs.nixlore.dev>
In-Reply-To: <539833@nixpkgs.nixlore.dev>
References: <539833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539833/commits/6e6c9a57b9929ad197b477eb5ccb4138a33f18fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulnx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulnx/package.nix b/pkgs/by-name/vu/vulnx/package.nix
index d2d44c2c582c..1f73b7a0260e 100644
--- a/pkgs/by-name/vu/vulnx/package.nix
+++ b/pkgs/by-name/vu/vulnx/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vulnx";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "vulnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HejAK/KXpQ9HouA3JpX7MoMzMUoMmKX7eEKwMGfgSx4=";
+    hash = "sha256-oIoLInhErN1AojJ8GLLfxsp4Yy/S0UjnCESrVfOGp/4=";
   };
 
-  vendorHash = "sha256-WVskArdIieEof/GDlzEZbY4QDYfAQyP0+Le24q+Kfu0=";
+  vendorHash = "sha256-xAdaTu/DRtolP6tXge42ntJvq7Wi9gDErRfX1HZposc=";
 
   subPackages = [ "cmd/vulnx/" ];
 
