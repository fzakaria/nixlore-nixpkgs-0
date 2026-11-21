From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiogram: 3.31.0 -> 3.33.0
Date: Sat, 21 Nov 2026 00:00:01 +0000
Message-ID: <591082.patch.d75fe6b03c37@nixpkgs.nixlore.dev>
In-Reply-To: <591082@nixpkgs.nixlore.dev>
References: <591082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591082/commits/d75fe6b03c37b0527bfe32f7018fa64495571bef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiogram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index d7e21eacf336..6c3c13eb5e4f 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiogram";
-  version = "3.31.0";
+  version = "3.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiogram";
     repo = "aiogram";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bW21mt1Vs4nDHopvd/fW7okRVI124CntXOxv1QCFWaY=";
+    hash = "sha256-4K+RwxPR14EPvYbLLgs4wsb5/6K0ybivuO98gYLfa3c=";
   };
 
   build-system = [ hatchling ];
