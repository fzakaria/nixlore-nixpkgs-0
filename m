From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsite: 0.1.0-unstable-2026-06-05 -> 0.2.0-unstable-2026-06-18
Date: Sun, 21 Jun 2026 04:56:09 +0000
Message-ID: <533823.patch.d3e970b6a81a@nixpkgs.nixlore.dev>
In-Reply-To: <533823@nixpkgs.nixlore.dev>
References: <533823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533823/commits/d3e970b6a81a908ee56e096cff6085f1c7a87aa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgsite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index c6cc48c9381f..5d36dc85b1cd 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0.1.0-unstable-2026-06-05";
+  version = "0.2.0-unstable-2026-06-18";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "deb78785c3ce936751c393f7eb5079a9ad63d841";
-    hash = "sha256-3K4O59BtJfDyiUKQ/OA20FLb/9LGyiutn6ULeiDFQ6g=";
+    rev = "78ee7d155e76c298e91b46983873b8dff09e8bb6";
+    hash = "sha256-0cPo7MrRNT8W0E6hyLy6WzB0hfv7OqDhz92UtJPLY34=";
   };
 
-  vendorHash = "sha256-jMHGQrGQjNsWNj7BnhRYDn17W+6VI3A940AkR4Rmvok=";
+  vendorHash = "sha256-pamVUaMpkNVGY9tWPHsIiqflthzwELFOxgn90ncor/U=";
 
   subPackages = [ "cmd/pkgsite" ];
 
