From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osc: add missing ruamel-yaml dependency
Date: Wed, 17 Dec 2025 23:08:39 +0000
Message-ID: <471834.patch.5dda5885d806@nixpkgs.nixlore.dev>
In-Reply-To: <471834@nixpkgs.nixlore.dev>
References: <471834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471834/commits/5dda5885d8063e69ddbab6ee6be3fdb28cba0880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79c2beb552c5ab264e099e1e4779431c2a67e3da)
---
 pkgs/development/python-modules/osc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/osc/default.nix b/pkgs/development/python-modules/osc/default.nix
index 2ea4c2023d31..5d1e3dd5cbc0 100644
--- a/pkgs/development/python-modules/osc/default.nix
+++ b/pkgs/development/python-modules/osc/default.nix
@@ -8,6 +8,7 @@
   rpm,
   urllib3,
   keyring,
+  ruamel-yaml,
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     urllib3
     cryptography
     keyring
+    ruamel-yaml
   ];
 
   postInstall = ''
