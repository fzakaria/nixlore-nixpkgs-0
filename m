From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marimo: 0.24.2 -> 0.25.0
Date: Wed, 30 Sep 2026 02:19:15 +0000
Message-ID: <568468.patch.cfcc20e9f36c@nixpkgs.nixlore.dev>
In-Reply-To: <568468@nixpkgs.nixlore.dev>
References: <568468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568468/commits/cfcc20e9f36c2c541af5b7b71ca83405ee7e76a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 964386c7abc9..ae2fcdc93c2e 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -32,13 +32,13 @@
 }:
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.24.2";
+  version = "0.25.0";
   pyproject = true;
 
   # The github archive does not include the static assets
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sOG/VfYF8aUizDQoo41EJCRp/SSqJBmahnFa7790aBI=";
+    hash = "sha256-AAWCdXgCfPnqLM4DngmcApqTI6NGfLFRACKJGMFgitE=";
   };
 
   build-system = [ uv-build ];
