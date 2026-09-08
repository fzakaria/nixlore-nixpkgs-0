From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed: 1.10.1 -> 1.10.2
Date: Tue, 08 Sep 2026 12:07:47 +0000
Message-ID: <561236.patch.b44e348fa785@nixpkgs.nixlore.dev>
In-Reply-To: <561236@nixpkgs.nixlore.dev>
References: <561236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561236/commits/b44e348fa785c4f31e81589b2c3758c8b13041f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index 8783e8f4955a..3d7b85e20ea6 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -14,17 +14,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
-  version = "1.10.1";
+  version = "1.10.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saylesss88";
     repo = "mdbook-rss-feed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YqjFURNnhgrUjimM0xZ4lK5Lw8LGu1hyNMGIGKMxQdo=";
+    hash = "sha256-eJ4gYozRVgGvwRuMuYnCeeW/yxa3PWF7aN39vyGVr2s=";
   };
 
-  cargoHash = "sha256-tpyPtRbXNnU+mL8Ejbfxo0ajflJDuKh37H5zysT5f8A=";
+  cargoHash = "sha256-6/hla7JdBrmcXkdGQJ98REYp0y1Q2PCGRj1DK6ML+Ms=";
 
   inherit buildFeatures;
 
