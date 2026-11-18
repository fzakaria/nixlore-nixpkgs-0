From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] der-ascii: 0.8.0 -> 0.12.0
Date: Wed, 18 Nov 2026 00:47:36 +0000
Message-ID: <589705.patch.756255bef69c@nixpkgs.nixlore.dev>
In-Reply-To: <589705@nixpkgs.nixlore.dev>
References: <589705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589705/commits/756255bef69c4e78df598f691ef0dadc4df8f733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/der-ascii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/der-ascii/package.nix b/pkgs/by-name/de/der-ascii/package.nix
index f64a2c08c943..0889eebea326 100644
--- a/pkgs/by-name/de/der-ascii/package.nix
+++ b/pkgs/by-name/de/der-ascii/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "der-ascii";
-  version = "0.8.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "der-ascii";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/9Go4fAwXmA3SLl0bP7aLy6fEItPZoscQ4pdA2GZuyM=";
+    sha256 = "sha256-I15y7d+nVt6VAdjqvNbMp06OjfAxoG4WLvNumhvPZ1o=";
   };
   vendorHash = null;
 
