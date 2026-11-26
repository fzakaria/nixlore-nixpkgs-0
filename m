From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runn: 1.11.1 -> 1.11.2
Date: Thu, 26 Nov 2026 21:07:22 +0000
Message-ID: <593845.patch.e8bbabba7c2b@nixpkgs.nixlore.dev>
In-Reply-To: <593845@nixpkgs.nixlore.dev>
References: <593845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593845/commits/e8bbabba7c2b48ea3fa0341221798841e6c1160c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runn/package.nix b/pkgs/by-name/ru/runn/package.nix
index 1587a9f56ba5..1ca768b8058c 100644
--- a/pkgs/by-name/ru/runn/package.nix
+++ b/pkgs/by-name/ru/runn/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "runn";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "runn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UKqjPNZmljzWlM6/vgXcUAhe9ggd46WprwvBhYpagj0=";
+    hash = "sha256-Qk+b/sqn+r/DiPr+cjjJvbaJz3PN+NE4Ehn2JFD+v5s=";
   };
 
-  vendorHash = "sha256-yrrn3/NcH35L9u56XWbGRKaHCQv8hIFhoULAZKFzR6w=";
+  vendorHash = "sha256-qw2/7OEW5eq8oSeH9g067OxzG2YdgD9XnlYU0Ah2iU0=";
 
   subPackages = [ "cmd/runn" ];
 
