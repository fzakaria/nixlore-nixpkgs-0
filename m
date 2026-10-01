From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msal: 1.37.0 -> 1.39.0
Date: Thu, 01 Oct 2026 23:31:33 +0000
Message-ID: <569228.patch.8db29133994d@nixpkgs.nixlore.dev>
In-Reply-To: <569228@nixpkgs.nixlore.dev>
References: <569228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569228/commits/8db29133994d45f2b328336f65b968e3c2105f7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AzureAD/microsoft-authentication-library-for-python/releases/tag/1.39.0
---
 pkgs/development/python-modules/msal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msal/default.nix b/pkgs/development/python-modules/msal/default.nix
index 9e4b3eddc90e..01686889bbbd 100644
--- a/pkgs/development/python-modules/msal/default.nix
+++ b/pkgs/development/python-modules/msal/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msal";
-  version = "1.37.0";
+  version = "1.39.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-GxZyoz7kZ8HXCzQbsWyv1RuzyBcUepW5MmN5SwOXG+w=";
+    hash = "sha256-arfeM15tf1cX4sfh2/huTdovas88Vnc7eNxT68Y5W18=";
   };
 
   build-system = [ setuptools ];
