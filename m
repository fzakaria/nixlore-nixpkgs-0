From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt_cpp: 13.2.3 -> 13.2.4
Date: Wed, 18 Nov 2026 04:22:16 +0000
Message-ID: <589748.patch.387e44f58ef5@nixpkgs.nixlore.dev>
In-Reply-To: <589748@nixpkgs.nixlore.dev>
References: <589748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589748/commits/387e44f58ef5959c1760b4ffe0c33202c7292b39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt_cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt_cpp/package.nix b/pkgs/by-name/mq/mqtt_cpp/package.nix
index 4503f2bd962a..68bf2977cb50 100644
--- a/pkgs/by-name/mq/mqtt_cpp/package.nix
+++ b/pkgs/by-name/mq/mqtt_cpp/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mqtt_cpp";
-  version = "13.2.3";
+  version = "13.2.4";
 
   src = fetchFromGitHub {
     owner = "redboltz";
     repo = "mqtt_cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ls/sOc/kKE/Y2OUuVHAgt+5U079FdwQz0GXHelWn5+4=";
+    hash = "sha256-EZo7Wk2ZtbF85VSSYyZgeB2CJJIKLRmQlhqD42YW+yI=";
   };
 
   nativeBuildInputs = [ cmake ];
