From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enc: 1.1.4 -> 1.1.5
Date: Wed, 12 Nov 2025 14:40:25 +0000
Message-ID: <460952.patch.9aa605d867bd@nixpkgs.nixlore.dev>
In-Reply-To: <460952@nixpkgs.nixlore.dev>
References: <460952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460952/commits/9aa605d867bdf16ee7eb7f6ef12f369f885469e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enc/package.nix b/pkgs/by-name/en/enc/package.nix
index 768a2c6a40dc..3bd454389f23 100644
--- a/pkgs/by-name/en/enc/package.nix
+++ b/pkgs/by-name/en/enc/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "enc";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "life4";
     repo = "enc";
     rev = version;
-    hash = "sha256-6CUSJCE37R6nypqxTEs4tk/Eqg7+ZNGKPit38Zz3r84=";
+    hash = "sha256-VBtjULav6ks2BYMVnUmOn/bAvonGDPia0eO7pJ1P5+Q=";
   };
 
-  vendorHash = "sha256-LK4WMz6AtFotUklim+ewK+pRn22UjBGxfqP7jBMWCNA=";
+  vendorHash = "sha256-u9PAYb51NZ4C1TqjwgzfSdcfAUrEcNfvwqjnZpyqB9I=";
 
   nativeBuildInputs = [ installShellFiles ];
 
