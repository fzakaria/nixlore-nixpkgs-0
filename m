From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bit-logo: 0.3.0 -> 0.4.0
Date: Fri, 14 Aug 2026 21:16:51 +0000
Message-ID: <552792.patch.6324df0cfcd6@nixpkgs.nixlore.dev>
In-Reply-To: <552792@nixpkgs.nixlore.dev>
References: <552792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552792/commits/6324df0cfcd698020ff5f9edc18147c0b0b6a54e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bit-logo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bit-logo/package.nix b/pkgs/by-name/bi/bit-logo/package.nix
index 81369089cf39..7ca0cb164386 100644
--- a/pkgs/by-name/bi/bit-logo/package.nix
+++ b/pkgs/by-name/bi/bit-logo/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bit-logo";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "paulilaaso";
     repo = "bit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iLwWKn8csoRkr5H8R2kpZVZCxsL0LDWHNvNoxyM6y98=";
+    hash = "sha256-CCRJFxVHe7FNGX5XC2SYWAzcMVNlHjUBt0El41Zo9Ww=";
   };
 
   vendorHash = "sha256-Zxw0NyZfM42ytn+vDExLwRgNLWsdGVLC3iNVpQd8VMw=";
