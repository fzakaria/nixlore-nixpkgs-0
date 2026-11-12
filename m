From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fanbox-dl: 0.29.1 -> 0.29.2
Date: Thu, 12 Nov 2026 03:09:40 +0000
Message-ID: <587000.patch.e587da7a6b70@nixpkgs.nixlore.dev>
In-Reply-To: <587000@nixpkgs.nixlore.dev>
References: <587000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587000/commits/e587da7a6b7003dfaa977cb162ab3843c0443630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fanbox-dl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fanbox-dl/package.nix b/pkgs/by-name/fa/fanbox-dl/package.nix
index fe6386592de3..4f3415530eb4 100644
--- a/pkgs/by-name/fa/fanbox-dl/package.nix
+++ b/pkgs/by-name/fa/fanbox-dl/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fanbox-dl";
-  version = "0.29.1";
+  version = "0.29.2";
 
   src = fetchFromGitHub {
     owner = "hareku";
     repo = "fanbox-dl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Cv4m0zVXqsp+OyYh3viXrJpoxOuQdGIWt1MNwxwwt7A=";
+    hash = "sha256-E10X8MJoZFDG9hepPJ8uqxIycpHDqYyIJWCiCW8K3mY=";
   };
 
-  vendorHash = "sha256-926PY/byA23wkugkdHLjiGmRgezzEiy4wiGpIXlWsNM=";
+  vendorHash = "sha256-kcD4YuI9bh2ipRKRTULOvjqaVZnc4OLpVHX5PtpgO0g=";
 
   # pings websites during testing
   doCheck = false;
