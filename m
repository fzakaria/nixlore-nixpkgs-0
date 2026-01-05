From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tantivy-go: 1.0.4 -> 1.0.5
Date: Mon, 05 Jan 2026 19:04:15 +0000
Message-ID: <477240.patch.0545d68f2c9d@nixpkgs.nixlore.dev>
In-Reply-To: <477240@nixpkgs.nixlore.dev>
References: <477240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477240/commits/0545d68f2c9d370d5a4cfa20a41e8f7a7d26da4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
