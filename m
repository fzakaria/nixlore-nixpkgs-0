From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzonneplan: 0.3.0 -> 0.3.2
Date: Sun, 15 Nov 2026 06:45:36 +0000
Message-ID: <588488.patch.1e74914fa5be@nixpkgs.nixlore.dev>
In-Reply-To: <588488@nixpkgs.nixlore.dev>
References: <588488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588488/commits/1e74914fa5be5ae49200e14a383ba2449fcf0429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzonneplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
index a3fbe50976f0..0b59645bb963 100644
--- a/pkgs/development/python-modules/pyzonneplan/default.nix
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzonneplan";
-  version = "0.3.0";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyzonneplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BL1Nik4zDOt8b0bw2y1mX+T3Ze6gqQS1EVszaTfUVaQ=";
+    hash = "sha256-sjE1Z2Odh5yC+kfGuEeF+n/gJyXtrWvFonfT4lM21T4=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
