From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.matplotlib: 3.11.1 -> 3.11.2
Date: Tue, 22 Sep 2026 09:59:35 +0000
Message-ID: <565799.patch.a9162e9e0bc0@nixpkgs.nixlore.dev>
In-Reply-To: <565799@nixpkgs.nixlore.dev>
References: <565799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565799/commits/a9162e9e0bc09515c14db0741c18fc1f424edc55
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matplotlib/matplotlib/releases/tag/v3.11.2
---
 pkgs/development/python-modules/matplotlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index ca9677848d91..c9076c972d19 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -69,13 +69,13 @@ let
 in
 
 buildPythonPackage (finalAttrs: {
-  version = "3.11.1";
+  version = "3.11.2";
   pname = "matplotlib";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-aWR9tXRpQceT1uRFpM00kyP/uH2cyVjCrYSmWbSDLTA=";
+    hash = "sha256-zsWWMWZA8rOUuPDaoOphqOroLQF7YgufICvvuXKlnqQ=";
   };
 
   env.XDG_RUNTIME_DIR = "/tmp";
