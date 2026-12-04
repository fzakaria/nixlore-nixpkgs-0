From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: 2.4.4 -> 2.4.6
Date: Fri, 04 Dec 2026 12:33:42 +0000
Message-ID: <597481.patch.ceba2a23eff6@nixpkgs.nixlore.dev>
In-Reply-To: <597481@nixpkgs.nixlore.dev>
References: <597481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597481/commits/ceba2a23eff6b072662c8f17580ff0bf47f2d7db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bichon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
index a64e3125aa0c..d9e2d86f8246 100644
--- a/pkgs/by-name/bi/bichon/package.nix
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -18,24 +18,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bichon";
-  version = "2.4.4";
+  version = "2.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustmailer";
     repo = "bichon";
     tag = finalAttrs.version;
-    hash = "sha256-Wv7EBl6Wa0/v5dphHg9ba6uEtjWnf6YRwJdGGnGycl8=";
+    hash = "sha256-2PftskqFAKFktaVjsIf1/2otU9fABEZ4bKdw0DKJtVw=";
   };
 
-  cargoHash = "sha256-YrF9EFOYZh8dBqMZNn5s8zCtq8iRI9+2AM0N8lMsnJ4=";
+  cargoHash = "sha256-vdz6NcRXT9LdT80FrH8ZxkVPc4sx3qWmzNJzd6+QyKM=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     sourceRoot = "${finalAttrs.src.name}/web";
     fetcherVersion = 4;
-    hash = "sha256-nKBz4WI0K/DyyIVAB6UEZDFn7OAM7WO21DEKJJMKLsE=";
+    hash = "sha256-gXl9w2jmK1eYgV8MjTCEKLbO4bGwJUBYzFSkfMMM99I=";
   };
   pnpmRoot = "web";
 
