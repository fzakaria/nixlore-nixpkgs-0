From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentry-sdk: 2.66.0 -> 2.67.1
Date: Mon, 10 Aug 2026 14:22:51 +0000
Message-ID: <551159.patch.b6d74c88f787@nixpkgs.nixlore.dev>
In-Reply-To: <551159@nixpkgs.nixlore.dev>
References: <551159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551159/commits/b6d74c88f78721a322f97c0b0c1111c9b04a81b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getsentry/sentry-python/compare/2.66.0...2.67.1

Changelog: https://github.com/getsentry/sentry-python/blob/2.67.1/CHANGELOG.md
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 2592a2da464b..08dbb2b0a7dd 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -69,14 +69,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentry-sdk";
-  version = "2.66.0";
+  version = "2.67.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-python";
     tag = finalAttrs.version;
-    hash = "sha256-0xHcTcJH7cNzQ16Yc+fkSKYE316Ztu6Bl7hTwtD97Ds=";
+    hash = "sha256-rK4FDEEymRs0okRVrx2+3BeqUrQ4aW67hB8XC4158Wo=";
   };
 
   postPatch = ''
