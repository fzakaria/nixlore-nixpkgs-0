From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomeconnect: 0.41.0 -> 0.43.0
Date: Tue, 17 Nov 2026 06:55:11 +0000
Message-ID: <589362.patch.5d8877efb497@nixpkgs.nixlore.dev>
In-Reply-To: <589362@nixpkgs.nixlore.dev>
References: <589362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589362/commits/5d8877efb497d877dd2c1720d94bd81c1e6d0f92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomeconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomeconnect/default.nix b/pkgs/development/python-modules/aiohomeconnect/default.nix
index 0813a8c39868..20df66893a06 100644
--- a/pkgs/development/python-modules/aiohomeconnect/default.nix
+++ b/pkgs/development/python-modules/aiohomeconnect/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomeconnect";
-  version = "0.41.0";
+  version = "0.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiohomeconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TUe8layhme3OMKKCAxKF5Ach8tAQ+FdalzXBfM8yiNY=";
+    hash = "sha256-bdvPYGHqi94BdHz8gwFkB6+Xw5PWMYAakOYEdXFZmMk=";
   };
 
   build-system = [ setuptools ];
