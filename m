From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedriver: 0.15.0 -> 0.15.0-4
Date: Wed, 19 Aug 2026 20:09:46 +0000
Message-ID: <554449.patch.ef1db86c4b26@nixpkgs.nixlore.dev>
In-Reply-To: <554449@nixpkgs.nixlore.dev>
References: <554449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554449/commits/ef1db86c4b2611066b3da3c6bd8ea1d3841be5b4
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedriver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
index e3624ab9b3b3..4a365820c818 100644
--- a/pkgs/by-name/on/onedriver/package.nix
+++ b/pkgs/by-name/on/onedriver/package.nix
@@ -13,13 +13,13 @@
 }:
 let
   pname = "onedriver";
-  version = "0.15.0";
+  version = "0.15.0-4";
 
   src = fetchFromGitHub {
     owner = "jstaf";
     repo = "onedriver";
     rev = "v${version}";
-    hash = "sha256-DCxF52CtA9KAP+yz5Rgzc/nUAXtZwfYAVU7oHREJlRY=";
+    hash = "sha256-8kJP6OAB/qykAiPvJS7hYbdWFFFhWuV+yjhSeeO5aBA=";
   };
 in
 buildGoModule {
