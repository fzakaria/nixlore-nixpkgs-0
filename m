From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-hammering: 0-unstable-2026-10-04 -> 0-unstable-2026-10-22
Date: Sat, 31 Oct 2026 01:30:06 +0000
Message-ID: <581218.patch.66eb2860e90b@nixpkgs.nixlore.dev>
In-Reply-To: <581218@nixpkgs.nixlore.dev>
References: <581218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581218/commits/66eb2860e90bef5238acd032f00b3e32989d5e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-hammering/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixpkgs-hammering/package.nix b/pkgs/by-name/ni/nixpkgs-hammering/package.nix
index 5def167a7e83..157fb7432452 100644
--- a/pkgs/by-name/ni/nixpkgs-hammering/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-hammering/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixpkgs-hammering";
-  version = "0-unstable-2026-10-04";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "jtojnar";
     repo = "nixpkgs-hammering";
-    rev = "04d6db9304fb08ffaf3d5780a8bb3da908f5ca69";
-    hash = "sha256-o0j00H8IQYmhKknJZdMhWEU5PRTOCXyOIyB3tz43Tz8=";
+    rev = "d4ec1603edd83c8081529eae1f58bc02246aca5c";
+    hash = "sha256-dAM3b8rJ831aQU3BKHjVrm8+4n/fbVpFeMuKqLSGD+k=";
   };
 
-  cargoHash = "sha256-IiZzJt7t5PlErciIU6r6fSKsWEJMZfqnPAqiX3G3BqU=";
+  cargoHash = "sha256-aBSwZOsRB1b/NrlqMfUWPazyeDA6YOEQQ5vOzpEwd/w=";
 
   nativeBuildInputs = [ makeWrapper ];
   postInstall = ''
