From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zwave-js-ui: 11.27.1 -> 11.27.3
Date: Thu, 10 Dec 2026 13:44:31 +0000
Message-ID: <600354.patch.3475e8b7e089@nixpkgs.nixlore.dev>
In-Reply-To: <600354@nixpkgs.nixlore.dev>
References: <600354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600354/commits/3475e8b7e08997a1075a3a55125cd83fd8c5426b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index c93804b5afc4..580f802a7ee0 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "11.27.1";
+  version = "11.27.3";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-bzjtrs4lk9z9SKskIhB+j7lPxsI0QChG65s/WDMMDbc=";
+    hash = "sha256-kQ9aAus5ciBKh8ODvnrGdsbE0FVr4h59axH2YnNEz7g=";
   };
-  npmDepsHash = "sha256-2p5K2bXizIj+Nm5FljDOWSfL2YUe4fl/FXDbuaHcLb4=";
+  npmDepsHash = "sha256-0orZlSdTBwpeWXcu3FMo7XWACcDF3rv14AI6X6AgJWo=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
