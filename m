From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moq: 0.7.1 -> 0.8.0
Date: Mon, 05 Oct 2026 11:37:08 +0000
Message-ID: <570479.patch.9ee89a579018@nixpkgs.nixlore.dev>
In-Reply-To: <570479@nixpkgs.nixlore.dev>
References: <570479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570479/commits/9ee89a579018d25442daff0de2c6a05def28dbbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moq/package.nix b/pkgs/by-name/mo/moq/package.nix
index ee62e6308574..f5a1f0c48632 100644
--- a/pkgs/by-name/mo/moq/package.nix
+++ b/pkgs/by-name/mo/moq/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "moq";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "matryer";
     repo = "moq";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-IJnP8aF0UJTEDlayZtxe0Qqs3RFTKT7O5ZiGtaULCMM=";
+    sha256 = "sha256-lIYRzDzZ/p74ZBTVViuPTfexZZgkpFK4wcjh9D/DoMc=";
   };
 
-  vendorHash = "sha256-Mwx2Z2oVFepNr911zERuoM79NlpXu13pVpXPJox86BA=";
+  vendorHash = "sha256-v1EImmEZGNE1RVT1ZRRgkcGD/gtZZky6E9LRtmRUyJM=";
 
   subPackages = [ "." ];
 
