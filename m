From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-group-chat: 1.19.1 -> 1.20.0
Date: Mon, 07 Dec 2026 14:14:56 +0000
Message-ID: <598779.patch.a4e7867faf5c@nixpkgs.nixlore.dev>
In-Reply-To: <598779@nixpkgs.nixlore.dev>
References: <598779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598779/commits/a4e7867faf5c30672be1c7dd9bb4eeabb291e38a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index 6fa5c1dbdf27..ee87992dea00 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-group-chat";
-  version = "1.19.1";
+  version = "1.20.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "thatSFguy";
     repo = "reticulum-group-chat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KgMEpUPF1d+0dyVi9HDDGcZ05PiJsFWQxEgGLONO6jo=";
+    hash = "sha256-+VVrREQzPQM/ygKi2v7UHZ0DnS1Uk0kI5Aa3kAfETos=";
   };
 
-  vendorHash = "sha256-qn3HGidwaUDPNhEVu2RE2Bax14LPJOuU2pAYF5sP+Z0=";
+  vendorHash = "sha256-49NTB1J36xbSEk4tjz8QYpSeAHuG2tDAHxc5m4VeBjw=";
 
   ldflags = [ "-s" ];
 
