From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezno: 0.0.23 -> parser-0.1.7
Date: Sun, 05 Apr 2026 18:11:32 +0000
Message-ID: <507015.patch.d3fc718a1d94@nixpkgs.nixlore.dev>
In-Reply-To: <507015@nixpkgs.nixlore.dev>
References: <507015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507015/commits/d3fc718a1d945566e2561ef6db5bfca39f4adf64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ez/ezno/package.nix b/pkgs/by-name/ez/ezno/package.nix
index 49dd5a54317a..f49b5c8b05d1 100644
--- a/pkgs/by-name/ez/ezno/package.nix
+++ b/pkgs/by-name/ez/ezno/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ezno";
-  version = "0.0.23";
+  version = "parser-0.1.7";
 
   src = fetchFromGitHub {
     owner = "kaleidawave";
