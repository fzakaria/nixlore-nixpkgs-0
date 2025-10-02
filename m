From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcaimi-st: 0-unstable-2025-03-12 -> 0-unstable-2025-09-22
Date: Thu, 02 Oct 2025 07:35:56 +0000
Message-ID: <447935.patch.670f1cbb92ac@nixpkgs.nixlore.dev>
In-Reply-To: <447935@nixpkgs.nixlore.dev>
References: <447935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447935/commits/670f1cbb92acf45c744908107b869268ee812e6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcaimi-st/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index daf38a1f725e..7dd3764102a2 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "mcaimi-st";
-  version = "0-unstable-2025-03-12";
+  version = "0-unstable-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "mcaimi";
     repo = "st";
-    rev = "f1ae5cdafadceaf622e1c0ff56da04803bf658b3";
-    hash = "sha256-rGru0LqbuJQ4QOts6xYDztAST0K5HCys2gUPZg2w4SE=";
+    rev = "667ded8e13457b0ba9d84b98545885e5a3e9dcc7";
+    hash = "sha256-LbMxZhNs0sfgTm0R+BqxZpUPjs0Y3a2H40BYdMzO2CU=";
   };
 
   nativeBuildInputs = [
