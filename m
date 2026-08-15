From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyrsync: 0.2.0 -> 0.3.0
Date: Sat, 15 Aug 2026 19:38:44 +0000
Message-ID: <553078.patch.1726a9ada0b0@nixpkgs.nixlore.dev>
In-Reply-To: <553078@nixpkgs.nixlore.dev>
References: <553078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553078/commits/1726a9ada0b0018cd9f648bd1a8af0fe841c833e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyrsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyrsync/package.nix b/pkgs/by-name/la/lazyrsync/package.nix
index 121d0dff62a6..58851fb29b94 100644
--- a/pkgs/by-name/la/lazyrsync/package.nix
+++ b/pkgs/by-name/la/lazyrsync/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lazyrsync";
-  version = "0.2.0";
+  version = "0.3.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "westpoint-io";
     repo = "lazyrsync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GKTHohpA9h+uqJS2dwgjMmGfl3KRbmE9Jt94YbprVKE=";
+    hash = "sha256-cM6FBNXSDOcPkAxf8gNtjaHl1mR7tH383zFIQlPj+GE=";
   };
 
-  cargoHash = "sha256-OE7TCcPRDqbtVXN/VDO4HckM6woV/0gzfNr8Di+m1Oo=";
+  cargoHash = "sha256-Qzy9N0km9kw+deg2tfFyffnTrLyuPWRS2yqmuX3CZrQ=";
 
   nativeCheckInputs = [ rsync ];
 
