From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzonneplan: 0.2.0 -> 0.3.2
Date: Tue, 03 Nov 2026 09:49:31 +0000
Message-ID: <582613.patch.8e6ad6ffff5a@nixpkgs.nixlore.dev>
In-Reply-To: <582613@nixpkgs.nixlore.dev>
References: <582613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582613/commits/8e6ad6ffff5a6d5f0dff2fee0955146064ac9300
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzonneplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
index 906a4b1cd810..0b59645bb963 100644
--- a/pkgs/development/python-modules/pyzonneplan/default.nix
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzonneplan";
-  version = "0.2.0";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyzonneplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uvNp/yP6k+qLlBXQmh0gM4kbFS8uAZfyonMGCvxbn38=";
+    hash = "sha256-sjE1Z2Odh5yC+kfGuEeF+n/gJyXtrWvFonfT4lM21T4=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
