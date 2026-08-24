From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedtest-go: 1.7.11 -> 1.8.3
Date: Mon, 24 Aug 2026 09:39:10 +0000
Message-ID: <556009.patch.d95c881b0a64@nixpkgs.nixlore.dev>
In-Reply-To: <556009@nixpkgs.nixlore.dev>
References: <556009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556009/commits/d95c881b0a6430c74b777fcb3497b802e5c197c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedtest-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/speedtest-go/package.nix b/pkgs/by-name/sp/speedtest-go/package.nix
index e2bd76d4b4f3..b4dcba2de76e 100644
--- a/pkgs/by-name/sp/speedtest-go/package.nix
+++ b/pkgs/by-name/sp/speedtest-go/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "speedtest-go";
-  version = "1.7.11";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "showwin";
     repo = "speedtest-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ziJOnnbFWHBZ48pcV8DCU10RNKijgedlHUQFdaXg9Qs=";
+    hash = "sha256-ItZypVHoqs12wR21GNIat4baRh2RIYuMBQiqQGoEJ78=";
   };
 
-  vendorHash = "sha256-6oiMuMGDEGueAwlJiqPIok+wetvoHdLuR/lSrerBnYw=";
+  vendorHash = "sha256-n4cF6P/eeQlPd5I6r79XtQnmRWTDvQ/nMEs791D7kn0=";
 
   excludedPackages = [ "example" ];
 
