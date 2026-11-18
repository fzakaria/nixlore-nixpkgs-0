From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-ui: 11.25.2 -> 11.27.0
Date: Wed, 18 Nov 2026 12:55:08 +0000
Message-ID: <589912.patch.9a935d729929@nixpkgs.nixlore.dev>
In-Reply-To: <589912@nixpkgs.nixlore.dev>
References: <589912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589912/commits/9a935d7299298ee3dca7f68383a6ec8fb083ba1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index 254752c88221..1b6dc60330c9 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "11.25.2";
+  version = "11.27.0";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-MXRNNYWWZ5Ei1dnwJcbmj1VPYXQFMqSm96sMOOWdWDs=";
+    hash = "sha256-w2kBewJ/mj9cUW3eh/KUPQKmBJtHkIipQ3RYDxr4/Qo=";
   };
-  npmDepsHash = "sha256-CubUTGebW/7raIUrITO1UlsusnxCZGf6WbCYwH/E1g0=";
+  npmDepsHash = "sha256-fHxL4/8TUGOmNfxFfTu9gp6QtkuXhmqf8EMQOh7HV0k=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
