From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pudb: 2025.1.5 -> 2026.1
Date: Sat, 17 Oct 2026 10:09:31 +0000
Message-ID: <575202.patch.d79f4ed5a424@nixpkgs.nixlore.dev>
In-Reply-To: <575202@nixpkgs.nixlore.dev>
References: <575202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575202/commits/d79f4ed5a424505ca0326464a872ac10bc1f1098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pudb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
index ba9cadfdb79b..5deede99b149 100644
--- a/pkgs/development/python-modules/pudb/default.nix
+++ b/pkgs/development/python-modules/pudb/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pudb";
-  version = "2025.1.5";
+  version = "2026.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5t7bgfw8jNzWbPYuhjN8uRNXDrssmUyatSAS0Fnghq0=";
+    hash = "sha256-4yyO7KRwh2mVSBl/EBsf4ZWrgYe5DhcfCjjMCFL8pzw=";
   };
 
   build-system = [ hatchling ];
