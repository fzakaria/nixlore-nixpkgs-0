From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tantivy-go: 1.0.4 -> 1.0.5
Date: Sat, 21 Mar 2026 16:11:09 +0000
Message-ID: <501978.patch.f50a58f779ea@nixpkgs.nixlore.dev>
In-Reply-To: <501978@nixpkgs.nixlore.dev>
References: <501978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501978/commits/f50a58f779eadfa04742ecade281d8915bf051be
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0545d68f2c9d370d5a4cfa20a41e8f7a7d26da4c)
---
 pkgs/by-name/ta/tantivy-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 5c93fc203c85..fc1661dc097f 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tantivy-go";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "tantivy-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ksHw+62JwQrzxLuXwYfTLOkC22Miz1Rpl5XX8+vPBcM=";
+    hash = "sha256-HZCCZXD0HLL9ojL3ZtUxhso3epAKYkemd7zEfD+/P4o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust";
