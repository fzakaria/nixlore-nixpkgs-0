From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: 2.4.0 -> 2.4.4
Date: Tue, 24 Nov 2026 14:02:54 +0000
Message-ID: <592582.patch.46977e46f006@nixpkgs.nixlore.dev>
In-Reply-To: <592582@nixpkgs.nixlore.dev>
References: <592582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592582/commits/46977e46f006ecf3cb64e4138676e9b5b2c1f137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bichon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
index 140a0a26535c..a64e3125aa0c 100644
--- a/pkgs/by-name/bi/bichon/package.nix
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -18,17 +18,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bichon";
-  version = "2.4.0";
+  version = "2.4.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustmailer";
     repo = "bichon";
     tag = finalAttrs.version;
-    hash = "sha256-evgj4HbiD2Ljh1DXS9hZjyW/81dQmFRAK9L53A80pk8=";
+    hash = "sha256-Wv7EBl6Wa0/v5dphHg9ba6uEtjWnf6YRwJdGGnGycl8=";
   };
 
-  cargoHash = "sha256-dZdjaAh+0ZDGtcH0jU7P+jtTgivFW7R4d4IOIoJC7Co=";
+  cargoHash = "sha256-YrF9EFOYZh8dBqMZNn5s8zCtq8iRI9+2AM0N8lMsnJ4=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
