From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fasttransform: 0.0.5 -> 0.0.6
Date: Mon, 30 Nov 2026 03:43:12 +0000
Message-ID: <595354.patch.dee445cb798c@nixpkgs.nixlore.dev>
In-Reply-To: <595354@nixpkgs.nixlore.dev>
References: <595354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595354/commits/dee445cb798cdacaaf8e12702a1ba37b6ffd5c1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fasttransform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransform/default.nix b/pkgs/development/python-modules/fasttransform/default.nix
index c5ea515c7708..abbd84dc2531 100644
--- a/pkgs/development/python-modules/fasttransform/default.nix
+++ b/pkgs/development/python-modules/fasttransform/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransform";
-  version = "0.0.5";
+  version = "0.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransform";
     tag = finalAttrs.version;
-    hash = "sha256-hGIbUzKW1HevBPUeh536nRoO2d48yPweurj4ozYxLr4=";
+    hash = "sha256-08DgFIBFRAwXSFiWeXmlDG8KeQ7xTqx9X++U8rlOvGs=";
   };
 
   build-system = [ setuptools ];
