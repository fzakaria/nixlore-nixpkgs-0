From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrcp: 0.11.6 -> 0.11.7
Date: Wed, 30 Sep 2026 23:34:59 +0000
Message-ID: <568815.patch.ae17d3f3ea49@nixpkgs.nixlore.dev>
In-Reply-To: <568815@nixpkgs.nixlore.dev>
References: <568815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568815/commits/ae17d3f3ea4916065f9a088368decc0ab82c1703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qr/qrcp/package.nix b/pkgs/by-name/qr/qrcp/package.nix
index cfda41f68fe4..004e31a59376 100644
--- a/pkgs/by-name/qr/qrcp/package.nix
+++ b/pkgs/by-name/qr/qrcp/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "qrcp";
-  version = "0.11.6";
+  version = "0.11.7";
 
   src = fetchFromGitHub {
     owner = "claudiodangelis";
     repo = "qrcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OLoGM9kG5k8iyCBQ8PW0i8WiSOASkW9S8YI1iRSb0Ic=";
+    hash = "sha256-1b+Npxoih41KIXsMCP3v5CXrjD6Tc7vssAcBi749Th8=";
   };
 
-  vendorHash = "sha256-BkR+hIbxIFuf3b4kHVkfC5Ex6/O7CVaFolKlcDPJ7YY=";
+  vendorHash = "sha256-caWENdKmZCuvXkw4jAABYDmyEr6+LvZc0glpI83XhdM=";
 
   subPackages = [ "." ];
 
