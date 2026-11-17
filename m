From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-10-26 -> 0-unstable-2026-11-16
Date: Tue, 17 Nov 2026 07:17:57 +0000
Message-ID: <589366.patch.1260f153c070@nixpkgs.nixlore.dev>
In-Reply-To: <589366@nixpkgs.nixlore.dev>
References: <589366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589366/commits/1260f153c070dc816ec0bab5935c8a92d8840253
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 66b0c0de5243..708ca8f51cb2 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "942a8faaca93b86a8d52e8407d420553c4ec5783";
-    hash = "sha256-EFSxhoSqG/aR++K34tbR1/ALV1eNZ5xocyZ57wmAISE=";
+    rev = "27173734feb06fbff961fcd4a6157bcbbb3c43e8";
+    hash = "sha256-Hdjig+v2PSTnn7Ise1MtYpJKsDyHQc5QMx+icurBWXc=";
   };
 
-  vendorHash = "sha256-5CpSzJEagGNnpMa3AHRku0rD5EprQj0jM24aBFECjjw=";
+  vendorHash = "sha256-SMiKCc+IY+HE5fAfLZPTCbQwWKPFncR3DokKo1UKN/s=";
 
   ldflags = [
     "-s"
