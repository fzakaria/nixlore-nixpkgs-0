From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflection-cpp: 0.4.0 -> 0.5.0
Date: Thu, 01 Oct 2026 19:24:28 +0000
Message-ID: <569141.patch.1ba4053e893f@nixpkgs.nixlore.dev>
In-Reply-To: <569141@nixpkgs.nixlore.dev>
References: <569141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569141/commits/1ba4053e893fcf7a287e8a5d3dfbee503f0e9fea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reflection-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reflection-cpp/package.nix b/pkgs/by-name/re/reflection-cpp/package.nix
index 0e01f4acd09f..96c5e1263083 100644
--- a/pkgs/by-name/re/reflection-cpp/package.nix
+++ b/pkgs/by-name/re/reflection-cpp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reflection-cpp";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "reflection-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ylaAS0zlkiJlBwibFBIyNOQ2h6IGRXTiKV1g6So9M9s=";
+    hash = "sha256-7zOSxl2bm7NSth3mrOvzJlnRj/9Uezlzd5sbhkM8lyc=";
   };
 
   nativeBuildInputs = [ cmake ];
