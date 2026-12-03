From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tesla-protocol: 4.0.1 -> 6.3.2
Date: Thu, 03 Dec 2026 08:22:44 +0000
Message-ID: <596979.patch.aa09269fe8a8@nixpkgs.nixlore.dev>
In-Reply-To: <596979@nixpkgs.nixlore.dev>
References: <596979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596979/commits/aa09269fe8a88c74660e35a1fd20e0177a08c68c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesla-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-protocol/default.nix b/pkgs/development/python-modules/tesla-protocol/default.nix
index a2e9c1ebcb9c..58783d4d1ee1 100644
--- a/pkgs/development/python-modules/tesla-protocol/default.nix
+++ b/pkgs/development/python-modules/tesla-protocol/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-protocol";
-  version = "4.0.1";
+  version = "6.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "tesla-protocol";
     tag = "@teslemetry/tesla-protocol@${finalAttrs.version}";
-    hash = "sha256-bW3AHgs/Eacml1FBBWUpTkwxFJqvF352o0O4nxxItLc=";
+    hash = "sha256-D8u++huTZJjXi3Y2eGNgmNrpRn5sfnqXcvS+vE5pdwM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
