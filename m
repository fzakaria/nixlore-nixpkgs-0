From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moxide: 0.2.0 -> 0.3.0
Date: Thu, 17 Jul 2025 13:34:22 +0000
Message-ID: <426105.patch.f31787a60124@nixpkgs.nixlore.dev>
In-Reply-To: <426105@nixpkgs.nixlore.dev>
References: <426105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426105/commits/f31787a601247da9312014a8981bd97796becb76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moxide/package.nix b/pkgs/by-name/mo/moxide/package.nix
index ac4bcca54a5f..f53a003d1c5f 100644
--- a/pkgs/by-name/mo/moxide/package.nix
+++ b/pkgs/by-name/mo/moxide/package.nix
@@ -5,15 +5,15 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "moxide";
-  version = "0.2.0";
+  version = "0.3.0";
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-nHp5KSU1mzsr3t8diREhs5fbxrJcJaEpciZNKCkmp5A=";
+  cargoHash = "sha256-j4yV86Hr6QZTZ/0Dy9y+2egxGqf1Z930Zg6dsKs5bxg=";
   src = fetchFromGitHub {
     owner = "dlurak";
     repo = "moxide";
     tag = "v${version}";
-    hash = "sha256-f3suE8Gz7V62+O1J3W+Ps2HhVCAhRmxRFfrB2Lc1Tz4=";
+    hash = "sha256-BTg1z3pU9mGnexlXBdJ5ZqJeykpzGmhCbEKtvVxGEKo=";
   };
 
   meta = {
