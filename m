From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resvg-py: 0.4.0 -> 0.5.0
Date: Wed, 19 Aug 2026 12:09:33 +0000
Message-ID: <554271.patch.1f472ae4e8ab@nixpkgs.nixlore.dev>
In-Reply-To: <554271@nixpkgs.nixlore.dev>
References: <554271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554271/commits/1f472ae4e8abecf74eb70b0fc33514f3439cded8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resvg-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/resvg-py/default.nix b/pkgs/development/python-modules/resvg-py/default.nix
index 494c9af24480..71962f5f4b87 100644
--- a/pkgs/development/python-modules/resvg-py/default.nix
+++ b/pkgs/development/python-modules/resvg-py/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resvg-py";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "baseplate-admin";
     repo = "resvg-py";
     tag = finalAttrs.version;
-    hash = "sha256-rVxZQG4h1QukNK52LFcmC2UMfiKjbj90hxGv/8Je5tA=";
+    hash = "sha256-MhHcI39CcaMP7a96jlMno+8/qs2tcmptEAXFQayRF18=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-+vklL6/8pQ4EWdCA2if9oEzAt+xgoP5c8KgeYUfuSq0=";
+    hash = "sha256-jRWcdtSSoXAqIJeXk6a4G440bP+ESV/sztsSfUv4+po=";
   };
 
   build-system = [
