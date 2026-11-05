From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-10-20 -> 0-unstable-2026-10-26
Date: Thu, 05 Nov 2026 08:16:55 +0000
Message-ID: <583511.patch.b30d3c61114a@nixpkgs.nixlore.dev>
In-Reply-To: <583511@nixpkgs.nixlore.dev>
References: <583511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583511/commits/b30d3c61114a3fb34eab060577ee9c93d6b3c618
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index e19bb377dca9..66b0c0de5243 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-10-20";
+  version = "0-unstable-2026-10-26";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "8e26fb9532e18e2f9c4ee86bcfdee993e7c0d3e2";
-    hash = "sha256-Ry5pTi1rs2b1vfQwExZ5wv2pKC7egVlPRGIc7q/8+w8=";
+    rev = "942a8faaca93b86a8d52e8407d420553c4ec5783";
+    hash = "sha256-EFSxhoSqG/aR++K34tbR1/ALV1eNZ5xocyZ57wmAISE=";
   };
 
   vendorHash = "sha256-5CpSzJEagGNnpMa3AHRku0rD5EprQj0jM24aBFECjjw=";
