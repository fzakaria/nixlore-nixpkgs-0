From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-group-chat: 1.18.1 -> 1.19.1
Date: Mon, 16 Nov 2026 03:35:33 +0000
Message-ID: <588872.patch.9138f3036383@nixpkgs.nixlore.dev>
In-Reply-To: <588872@nixpkgs.nixlore.dev>
References: <588872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588872/commits/9138f3036383d15753409a8d30bca60beb9a16a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index 808e639a70a9..faf48ef3d649 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-group-chat";
-  version = "1.18.1";
+  version = "1.19.1";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "thatSFguy";
     repo = "reticulum-group-chat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dORdsrLYrWyJvgMDhuv9IBgJr2rCSEQuYIKFxDAHE1Y=";
+    hash = "sha256-KgMEpUPF1d+0dyVi9HDDGcZ05PiJsFWQxEgGLONO6jo=";
   };
 
-  vendorHash = "sha256-c/UUeg1bZRGFm2HLB3s/yzvfe7mg8w+WpBjLdvTvCmw=";
+  vendorHash = "sha256-qn3HGidwaUDPNhEVu2RE2Bax14LPJOuU2pAYF5sP+Z0=";
 
   ldflags = [ "-s" ];
 
