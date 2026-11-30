From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioghost: 0.4.37 -> 0.4.39
Date: Mon, 30 Nov 2026 21:22:14 +0000
Message-ID: <595803.patch.3c06b294850a@nixpkgs.nixlore.dev>
In-Reply-To: <595803@nixpkgs.nixlore.dev>
References: <595803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595803/commits/3c06b294850a60ff357c1a765f72ebd54ad4ee42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioghost/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioghost/default.nix b/pkgs/development/python-modules/aioghost/default.nix
index 8bf1d5309f85..55805d8994de 100644
--- a/pkgs/development/python-modules/aioghost/default.nix
+++ b/pkgs/development/python-modules/aioghost/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioghost";
-  version = "0.4.37";
+  version = "0.4.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "aioghost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RltF24IWg/nA2izGsM84PS028rDgYP+04aZnhYnHcXM=";
+    hash = "sha256-AYoW9gK2gbOIKBoAfF4JipBqVuYcboS2GK1U6mSEL/0=";
   };
 
   build-system = [ hatchling ];
