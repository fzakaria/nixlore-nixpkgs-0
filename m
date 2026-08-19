From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed: 1.8.1 -> 1.10.1
Date: Wed, 19 Aug 2026 11:05:13 +0000
Message-ID: <554252.patch.9a4db9cccca5@nixpkgs.nixlore.dev>
In-Reply-To: <554252@nixpkgs.nixlore.dev>
References: <554252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554252/commits/9a4db9cccca5d353e71b403b3a1211412caf3642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index f7ed2edf6d8b..8783e8f4955a 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -14,17 +14,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
-  version = "1.8.1";
+  version = "1.10.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saylesss88";
     repo = "mdbook-rss-feed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EABRjqnNRNRyfbZBwzh8NMpFuE+voxAr2ugSB+8sIBw=";
+    hash = "sha256-YqjFURNnhgrUjimM0xZ4lK5Lw8LGu1hyNMGIGKMxQdo=";
   };
 
-  cargoHash = "sha256-UkoNcwEq2Ga3PEF04Xly++VdBekdCBKSHggIGXjTMXU=";
+  cargoHash = "sha256-tpyPtRbXNnU+mL8Ejbfxo0ajflJDuKh37H5zysT5f8A=";
 
   inherit buildFeatures;
 
