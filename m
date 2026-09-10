From: "stamnostomp" <stamno@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] proton-core: 0.7.0 -> 0.7.4
Date: Thu, 10 Sep 2026 19:41:49 +0000
Message-ID: <561983.patch.931e632225c9@nixpkgs.nixlore.dev>
In-Reply-To: <561983@nixpkgs.nixlore.dev>
References: <561983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561983/commits/931e632225c9c41c0102f7a89ea83c1fbea9a468
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ProtonVPN/python-proton-core/blob/stable/versions.yml

Assisted-by: opencode big-pickle
---
 pkgs/development/python-modules/proton-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
index 3fb26e3c84af..a3c60299af29 100644
--- a/pkgs/development/python-modules/proton-core/default.nix
+++ b/pkgs/development/python-modules/proton-core/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "proton-core";
-  version = "0.7.0";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-core";
     tag = "v${version}";
-    hash = "sha256-ZT/LkppzeEDGs9aOCx561fA1EgAShPCnMs8c05mgF0k=";
+    hash = "sha256-WTxFGua0OhgqsxgZJUI3M+WvUeYF9MsYVIa6Us7UfZ0=";
   };
 
   build-system = [ setuptools ];
