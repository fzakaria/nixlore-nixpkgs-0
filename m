From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-tools: 1.12.0 -> 1.12.2
Date: Sat, 14 Nov 2026 23:24:31 +0000
Message-ID: <588394.patch.7cff85bf8a48@nixpkgs.nixlore.dev>
In-Reply-To: <588394@nixpkgs.nixlore.dev>
References: <588394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588394/commits/7cff85bf8a48cc15fa5ca53cfad8bc7feadefd0f
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/apache/avro/releases/tag/release-1.12.2
---
 pkgs/by-name/av/avro-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avro-tools/package.nix b/pkgs/by-name/av/avro-tools/package.nix
index eb01fac8f562..20aca72385ef 100644
--- a/pkgs/by-name/av/avro-tools/package.nix
+++ b/pkgs/by-name/av/avro-tools/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "avro-tools";
-  version = "1.12.0";
+  version = "1.12.2";
 
   src = fetchurl {
     url = "mirror://maven/org/apache/avro/avro-tools/${finalAttrs.version}/avro-tools-${finalAttrs.version}.jar";
-    sha256 = "sha256-+OTQ2UWFLcL5HDv4j33LjKvADg/ClbuS6JPlSUXggIU=";
+    sha256 = "sha256-YiDovAiar5F82tTNNYvWUfwDlMDl3bizbaQCASwpSmg=";
   };
   sourceRoot = ".";
 
