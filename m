From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart-schema: 0.24.0 -> 0.25.0
Date: Sat, 05 Sep 2026 12:22:35 +0000
Message-ID: <560199.patch.d33692c801dd@nixpkgs.nixlore.dev>
In-Reply-To: <560199@nixpkgs.nixlore.dev>
References: <560199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560199/commits/d33692c801dde6a95e4fc98201aebf790a07d503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart-schema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
index 0c852ca28681..1d4f3e2e763d 100644
--- a/pkgs/development/python-modules/quart-schema/default.nix
+++ b/pkgs/development/python-modules/quart-schema/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "quart-schema";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-schema";
     tag = finalAttrs.version;
-    hash = "sha256-U42UUDqix/397y332XWf9S5TFso7aEKTF4oIXh/gEtc=";
+    hash = "sha256-wWLUZFckm6Us6tTvi5AWslNrFsCDIth9EDw2DHqhSt0=";
   };
 
   build-system = [ pdm-backend ];
