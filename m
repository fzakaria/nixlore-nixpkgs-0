From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-ui: 11.27.0 -> 11.27.1
Date: Mon, 30 Nov 2026 12:38:49 +0000
Message-ID: <595544.patch.6186eb9463eb@nixpkgs.nixlore.dev>
In-Reply-To: <595544@nixpkgs.nixlore.dev>
References: <595544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595544/commits/6186eb9463eb6be80ab7efc381612858968a5248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index 1b6dc60330c9..c93804b5afc4 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "11.27.0";
+  version = "11.27.1";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-w2kBewJ/mj9cUW3eh/KUPQKmBJtHkIipQ3RYDxr4/Qo=";
+    hash = "sha256-bzjtrs4lk9z9SKskIhB+j7lPxsI0QChG65s/WDMMDbc=";
   };
-  npmDepsHash = "sha256-fHxL4/8TUGOmNfxFfTu9gp6QtkuXhmqf8EMQOh7HV0k=";
+  npmDepsHash = "sha256-2p5K2bXizIj+Nm5FljDOWSfL2YUe4fl/FXDbuaHcLb4=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
