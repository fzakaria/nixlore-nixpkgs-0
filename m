From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jq: 1.10.2 -> 1.11.0
Date: Mon, 19 Jan 2026 18:01:19 +0000
Message-ID: <481719.patch.e8556f137f94@nixpkgs.nixlore.dev>
In-Reply-To: <481719@nixpkgs.nixlore.dev>
References: <481719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481719/commits/e8556f137f94e93d53e35e9218c91b63005fd44e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
index e73dce818dbf..01c93b61a9fe 100644
--- a/pkgs/development/python-modules/jq/default.nix
+++ b/pkgs/development/python-modules/jq/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "jq";
-  version = "1.10.2";
+  version = "1.11.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mwilliamson";
     repo = "jq.py";
     tag = version;
-    hash = "sha256-1BhRX9OWCfHnelktsrje4ejFxMTpSaGbYuocQ2H4pAI=";
+    hash = "sha256-v5Hi3SkLKX7KrCHiXDuEThSLghDU5VVhNGt1KpMEqC4=";
   };
 
   env.JQPY_USE_SYSTEM_LIBS = 1;
