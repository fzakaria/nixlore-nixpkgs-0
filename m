From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloudflare: 5.10.0 -> 5.11.0
Date: Sat, 05 Dec 2026 15:10:46 +0000
Message-ID: <597964.patch.608729cd1218@nixpkgs.nixlore.dev>
In-Reply-To: <597964@nixpkgs.nixlore.dev>
References: <597964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597964/commits/608729cd121840fb68fc39c86f4dac0da01e9f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index 15ff20bdee06..44f179eeb3ff 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "cloudflare";
-  version = "5.10.0";
+  version = "5.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PhrI9x9QmNw1Qb/XeuDTq9cQrr70gJMCHn039rtYTKA=";
+    hash = "sha256-ZyrXSKSY47LcZKo6jDcMhYs7RMkTuZSRW8g9sPBJa7M=";
   };
 
   postPatch = ''
