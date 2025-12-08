From: "builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-tui: 0.9.1 -> 0.9.2
Date: Mon, 08 Dec 2025 06:29:05 +0000
Message-ID: <468889.patch.de9ccf73d1e0@nixpkgs.nixlore.dev>
In-Reply-To: <468889@nixpkgs.nixlore.dev>
References: <468889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468889/commits/de9ccf73d1e0155fe12cd329e017f28c4b205102
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-tui/package.nix b/pkgs/by-name/wi/wiki-tui/package.nix
index 29f3949cab31..3801f7fe4b15 100644
--- a/pkgs/by-name/wi/wiki-tui/package.nix
+++ b/pkgs/by-name/wi/wiki-tui/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wiki-tui";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "Builditluc";
     repo = "wiki-tui";
     tag = "v${version}";
-    hash = "sha256-eTDxRrTP9vX7F1lmDCuF6g1pfaZChqB8Pv1kfrd7I9w=";
+    hash = "sha256-hUAe2mzz/4xdpyPE2rbTq5WKk0bNa4dSFocFiCXyO4Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  cargoHash = "sha256-Pe6mNbn4GFjhpFZeWMlaRt7Bj5BLiIy789hXWkII2ps=";
+  cargoHash = "sha256-0M3vHj/dzHcI2FJLramTsFMw4m/WGp9vX9Tq52dSW1o=";
 
   meta = {
     description = "Simple and easy to use Wikipedia Text User Interface";
