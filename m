From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed: 1.7.0 -> 1.8.1
Date: Mon, 10 Aug 2026 15:20:51 +0000
Message-ID: <551174.patch.97ddb0d2df26@nixpkgs.nixlore.dev>
In-Reply-To: <551174@nixpkgs.nixlore.dev>
References: <551174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551174/commits/97ddb0d2df260f0a7d6440984b7366b8bf9afe1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index ceba9a055426..f13fb87b1f7e 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
-  version = "1.7.0";
+  version = "1.8.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saylesss88";
     repo = "mdbook-rss-feed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uIEl9lHHsTMV+ft9Zn42zzL1A8HRV17zuf/FBh973/E=";
+    hash = "sha256-EABRjqnNRNRyfbZBwzh8NMpFuE+voxAr2ugSB+8sIBw=";
   };
 
-  cargoHash = "sha256-/tm0rciW4Nif3nfAokZ1P2eDkC1hXY6owccyev+kVZ0=";
+  cargoHash = "sha256-UkoNcwEq2Ga3PEF04Xly++VdBekdCBKSHggIGXjTMXU=";
 
   passthru.updateScript = nix-update-script { };
 
