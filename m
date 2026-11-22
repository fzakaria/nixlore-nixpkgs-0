From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydocket: 0.28.0 -> 0.31.0
Date: Sun, 22 Nov 2026 05:34:20 +0000
Message-ID: <591599.patch.678ef6c2f356@nixpkgs.nixlore.dev>
In-Reply-To: <591599@nixpkgs.nixlore.dev>
References: <591599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591599/commits/678ef6c2f3569180f34d6da96ae8068de24f748b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index eb0ce2e1a409..75bd9961a576 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.28.0";
+  version = "0.31.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
     tag = "python/v${finalAttrs.version}";
-    hash = "sha256-X9lOHTw5lvcklMgR0wRUcYJCI9qVhy2Bs2FXsCI8g84=";
+    hash = "sha256-Fhk4AF6XnWO1iw12wcLrCEwpOiTtqn64wpQ4InzG/d4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
