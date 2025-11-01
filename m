From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2025-09-10 -> 0-unstable-2025-10-31
Date: Sat, 01 Nov 2025 04:33:19 +0000
Message-ID: <457446.patch.5b7f51fbfaa1@nixpkgs.nixlore.dev>
In-Reply-To: <457446@nixpkgs.nixlore.dev>
References: <457446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457446/commits/5b7f51fbfaa1a087fb79439ee9e735478e75bca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 9524664729a1..a9619332d1c4 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2025-09-10";
+  version = "0-unstable-2025-10-31";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "7c9f3d9f02d8725822594009ffa1742db44fc857";
-    hash = "sha256-ah7Qct0MHRsH5bktyat/Q5mxJKACJl/ci2IVOl5mzvE=";
+    rev = "491ba0313e7890443ea9efefe83529821ca5689f";
+    hash = "sha256-7ZY2s/dC6+ITxnoaOWP8VnB1hYwaVfxMTWh6OlqOuc4=";
   };
 
   missingHashes = ./missing-hashes.json;
