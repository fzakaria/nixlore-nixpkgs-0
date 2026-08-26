From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-swagger: 0.36.4 -> 0.36.5
Date: Wed, 26 Aug 2026 00:01:03 +0000
Message-ID: <556570.patch.60b0dd7b4fe5@nixpkgs.nixlore.dev>
In-Reply-To: <556570@nixpkgs.nixlore.dev>
References: <556570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556570/commits/60b0dd7b4fe5b169cff3a9c8038ee27675e898ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-swagger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-swagger/package.nix b/pkgs/by-name/go/go-swagger/package.nix
index 6ceaaba76fa6..f602c78da7be 100644
--- a/pkgs/by-name/go/go-swagger/package.nix
+++ b/pkgs/by-name/go/go-swagger/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-swagger";
-  version = "0.36.4";
+  version = "0.36.5";
 
   src = fetchFromGitHub {
     owner = "go-swagger";
     repo = "go-swagger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ZZeyHE3zxX85w7V6/3W0gZ+9C9SMs0AtpSnA3iAvZ8=";
+    hash = "sha256-4EBmCMOCAtpyDmNxlPpnIpUBlQaF+0GIIum1QHT8OrA=";
   };
 
-  vendorHash = "sha256-XkYKYSqSDA9kqqRXjzPQxEf9nxFF3yxLmI/AC/0HXFY=";
+  vendorHash = "sha256-AUNPwDqJeJuVB3h9igx9+MN44qIqab7cX3U7XT/vow0=";
 
   doCheck = false;
 
