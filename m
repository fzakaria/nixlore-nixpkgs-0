From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpprobe: 0.12.12 -> 0.12.13
Date: Tue, 27 Oct 2026 18:04:04 +0000
Message-ID: <579738.patch.771931823f7d@nixpkgs.nixlore.dev>
In-Reply-To: <579738@nixpkgs.nixlore.dev>
References: <579738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579738/commits/771931823f7d04a9bd7e8729cb02fbcda120c6b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpprobe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
index 594488298d2e..ca4cb7d7c266 100644
--- a/pkgs/by-name/wp/wpprobe/package.nix
+++ b/pkgs/by-name/wp/wpprobe/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wpprobe";
-  version = "0.12.12";
+  version = "0.12.13";
 
   src = fetchFromGitHub {
     owner = "Chocapikk";
     repo = "wpprobe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aaZd/L/gLD7PEFEbLxthhEuhFmKAYMYAObyU/Mmkgys=";
+    hash = "sha256-9ug+naCJLZHOXEY62MZqqd2R4LaVVki4jM8ETeV72Tg=";
   };
 
   vendorHash = "sha256-0l7n6u2iODxoVR1fIMyUBaQj7cYk0Q5VnXUePaqOHXc=";
