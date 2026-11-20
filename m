From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioghost: 0.4.35 -> 0.4.37
Date: Fri, 20 Nov 2026 04:15:37 +0000
Message-ID: <590731.patch.bcd9fe03a90b@nixpkgs.nixlore.dev>
In-Reply-To: <590731@nixpkgs.nixlore.dev>
References: <590731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590731/commits/bcd9fe03a90bda87a619d7306e8f45ba6b7901b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioghost/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioghost/default.nix b/pkgs/development/python-modules/aioghost/default.nix
index 3970001068c8..8bf1d5309f85 100644
--- a/pkgs/development/python-modules/aioghost/default.nix
+++ b/pkgs/development/python-modules/aioghost/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioghost";
-  version = "0.4.35";
+  version = "0.4.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "aioghost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-81j2g1sC96WKVzJgKPkz46TZhHb6q2ORqhmb6UyE64s=";
+    hash = "sha256-RltF24IWg/nA2izGsM84PS028rDgYP+04aZnhYnHcXM=";
   };
 
   build-system = [ hatchling ];
