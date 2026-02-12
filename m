From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt_cpp: 13.2.2 -> 13.2.3
Date: Thu, 12 Feb 2026 01:59:32 +0000
Message-ID: <489614.patch.efa2aa90070a@nixpkgs.nixlore.dev>
In-Reply-To: <489614@nixpkgs.nixlore.dev>
References: <489614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489614/commits/efa2aa90070a07a72430f71142853dacc18048e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt_cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt_cpp/package.nix b/pkgs/by-name/mq/mqtt_cpp/package.nix
index 1df6bc114e37..4503f2bd962a 100644
--- a/pkgs/by-name/mq/mqtt_cpp/package.nix
+++ b/pkgs/by-name/mq/mqtt_cpp/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mqtt_cpp";
-  version = "13.2.2";
+  version = "13.2.3";
 
   src = fetchFromGitHub {
     owner = "redboltz";
     repo = "mqtt_cpp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L1XscNriCBZF3PB2QXhA08s9aUqoQ1SwE9wnHHCUHvg=";
+    hash = "sha256-Ls/sOc/kKE/Y2OUuVHAgt+5U079FdwQz0GXHelWn5+4=";
   };
 
   nativeBuildInputs = [ cmake ];
