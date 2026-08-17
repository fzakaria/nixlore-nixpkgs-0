From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vors: 5.0.0 -> 6.3.0
Date: Mon, 17 Aug 2026 07:19:55 +0000
Message-ID: <553558.patch.4c5f8529803d@nixpkgs.nixlore.dev>
In-Reply-To: <553558@nixpkgs.nixlore.dev>
References: <553558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553558/commits/4c5f8529803dd6799a7e4fa4f23fd391df09873f
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index c45192b2e6e5..c5b8cbcb9774 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -23,11 +23,11 @@
 
 buildGoModule (finalAttrs: {
   pname = "vors";
-  version = "5.0.0";
+  version = "6.3.0";
 
   src = fetchurl {
     url = "http://www.vors.stargrave.org/download/vors-${finalAttrs.version}.tar.zst";
-    hash = "sha256-DpwnhfexF/yw2emn1xrhKbGNbk9Z6wm5A2azQSAdmpA=";
+    hash = "sha256-N/ELiTB2T/2iSKFOS7W0hhqcSzRNxBBfkwqIRLnKYZw=";
   };
 
   vendorHash = null;
