From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-gui: 3.0.26 -> 3.0.27
Date: Thu, 22 Oct 2026 20:36:30 +0000
Message-ID: <577527.patch.d01248ad6fdf@nixpkgs.nixlore.dev>
In-Reply-To: <577527@nixpkgs.nixlore.dev>
References: <577527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577527/commits/d01248ad6fdfc8962f048d8c0e7191ec683b365e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
index c9a7d34d3c4b..37fa479bc78a 100644
--- a/pkgs/by-name/se/seadrive-gui/package.nix
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-gui";
-  version = "3.0.26";
+  version = "3.0.27";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-i/AsCqEsxDbGGenwUk/uAqf/VTrdM9UUMfPSMQ/pLAM=";
+    hash = "sha256-QJ8ZZA25OcSoVIFvAQ9WMB1nTHWCxcu7DnTV1UIuMrA=";
   };
 
   # Fix cmake modernization warning.
