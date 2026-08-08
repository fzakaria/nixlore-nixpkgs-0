From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] url-parser: 2.1.20 -> 2.1.21
Date: Sat, 08 Aug 2026 12:48:38 +0000
Message-ID: <550474.patch.c8014d08ae19@nixpkgs.nixlore.dev>
In-Reply-To: <550474@nixpkgs.nixlore.dev>
References: <550474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550474/commits/c8014d08ae19d61bdcbb30566a898c9b4221904b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/url-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/url-parser/package.nix b/pkgs/by-name/ur/url-parser/package.nix
index 7cc5d17a2ad4..313d5933688a 100644
--- a/pkgs/by-name/ur/url-parser/package.nix
+++ b/pkgs/by-name/ur/url-parser/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "url-parser";
-  version = "2.1.20";
+  version = "2.1.21";
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "url-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kziMcKDgzMkzd7ws3Av0sXU/2g2SigreqWHimElndN8=";
+    hash = "sha256-4xgfF7tvgqW/xsNacnkySDg8B25sf00xnLDk/PPWgvw=";
   };
 
   vendorHash = "sha256-RRJldiSjdtVRZBdspf+BmqWmu0i7702Jee30ypdqYNg=";
