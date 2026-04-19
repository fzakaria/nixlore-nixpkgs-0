From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] tinyxxd: 1.3.14 -> 1.3.15
Date: Sun, 19 Apr 2026 19:33:26 +0000
Message-ID: <511530.patch.0bc3c3eb3700@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/0bc3c3eb3700d9dcb6f73ae283423e4865b02e52
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/xyproto/tinyxxd/releases/tag/v1.3.15
---
 pkgs/by-name/ti/tinyxxd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index afac5a7d510c..c149c0f7c3b6 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyxxd";
-  version = "1.3.14";
+  version = "1.3.15";
 
   src = fetchFromGitHub {
     repo = "tinyxxd";
     owner = "xyproto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iN7i5XtGfvtRX8MA2IWiPsS2PYkmKTrztfvgLtoIq2o=";
+    hash = "sha256-JLu3x54/kpKhvfTeWovxmV+/bEB4MqaNlFPrHnM/+ko=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
