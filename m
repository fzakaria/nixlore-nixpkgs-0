From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgraph-sdk: 1.65.0 -> 1.66.0
Date: Mon, 09 Nov 2026 23:06:22 +0000
Message-ID: <585765.patch.6870a851cac2@nixpkgs.nixlore.dev>
In-Reply-To: <585765@nixpkgs.nixlore.dev>
References: <585765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585765/commits/6870a851cac2e6e89b39522d915b5256864cfd62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index f6dcb94c798a..a264ccd93d17 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msgraph-sdk";
-  version = "1.65.0";
+  version = "1.66.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wSRT77e0eGav4RAxkGAll4ALsNaXIVs2B10e2WIIPIg=";
+    hash = "sha256-rn+I9XBgWSIBUpRQsC3bA+6BySr60mVmufsoL24Sj5I=";
   };
 
   build-system = [ flit-core ];
