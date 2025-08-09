From: "adjoly" <contact@adjoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentry-sdk: 2.25.0 -> 2.26.1
Date: Sat, 09 Aug 2025 13:48:37 +0000
Message-ID: <432267.patch.c60640701680@nixpkgs.nixlore.dev>
In-Reply-To: <432267@nixpkgs.nixlore.dev>
References: <432267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432267/commits/c606407016801a511c519f0790b935241a8cb4b1
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sentry-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 076a82996763..8f53c7c2e07b 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -67,7 +67,7 @@
 
 buildPythonPackage rec {
   pname = "sentry-sdk";
-  version = "2.25.0";
+  version = "2.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
