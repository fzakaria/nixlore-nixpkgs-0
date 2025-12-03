From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-yml-header: 0.1.4 -> 0.1.5
Date: Wed, 03 Dec 2025 16:23:18 +0000
Message-ID: <467525.patch.7c96d75875e5@nixpkgs.nixlore.dev>
In-Reply-To: <467525@nixpkgs.nixlore.dev>
References: <467525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467525/commits/7c96d75875e5a8d2c8aa353164398b2008d15766
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-yml-header/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-yml-header/package.nix b/pkgs/by-name/md/mdbook-yml-header/package.nix
index d0eee046e3ca..f19a6c00e9ae 100644
--- a/pkgs/by-name/md/mdbook-yml-header/package.nix
+++ b/pkgs/by-name/md/mdbook-yml-header/package.nix
@@ -7,17 +7,17 @@
 
 let
   pname = "mdbook-yml-header";
-  version = "0.1.4";
+  version = "0.1.5";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-qRAqZUKOiXTh4cJjczBQ9zAL6voaDvko7elfE6eB2jA=";
+    hash = "sha256-QlclxqH6cKo9QZyUBFCcujT9liTc8lmEheyjFKK7N58=";
   };
 
-  cargoHash = "sha256-C8M2Y7igeDmi337GXWmLcwNTGr1/CTHWWTuMPDtkqxs=";
+  cargoHash = "sha256-iBvVes32G0Ji9gk97axeTzbXlVh0Qn9Bzj64G6oEDFM=";
 
   passthru.updateScript = nix-update-script { };
 
