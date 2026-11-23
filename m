From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-typescript-api: 13.14.0 -> 13.15.0
Date: Mon, 23 Nov 2026 13:11:44 +0000
Message-ID: <592118.patch.a34a3c3ec2eb@nixpkgs.nixlore.dev>
In-Reply-To: <592118@nixpkgs.nixlore.dev>
References: <592118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592118/commits/a34a3c3ec2eb682f272d1c062516395012fb52e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-typescript-api/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
index 7e6b24b910eb..6041da70f26c 100644
--- a/pkgs/by-name/sw/swagger-typescript-api/package.nix
+++ b/pkgs/by-name/sw/swagger-typescript-api/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "swagger-typescript-api";
-  version = "13.14.0";
+  version = "13.15.0";
 
   src = fetchFromGitHub {
     owner = "acacode";
     repo = "swagger-typescript-api";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kmmvyTH8oW2AEYID5U+cHoni1hKZ2OwwINoBI1jRvcA=";
+    hash = "sha256-hWdQXs27kT3yxqj9XERDZzCMlKeQiy0TO6qV2vYiQOI=";
   };
 
   node_modules = stdenv.mkDerivation {
