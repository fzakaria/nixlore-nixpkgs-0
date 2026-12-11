From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dtschema: 2026.09 -> 2026.12
Date: Fri, 11 Dec 2026 00:43:37 +0000
Message-ID: <600571.patch.a8c371b148b8@nixpkgs.nixlore.dev>
In-Reply-To: <600571@nixpkgs.nixlore.dev>
References: <600571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600571/commits/a8c371b148b85c2d7bd5ee40b33ef736b205980a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index d969580b1447..2542f5b47792 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dtschema";
-  version = "2026.09";
+  version = "2026.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devicetree-org";
     repo = "dt-schema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7GLRG6l05IGS9E2BoOYMYv7vk2hDU5wt0jPiflwhxWc=";
+    hash = "sha256-8PbMM7y7ELf81tnKxFxfR9tHX+NO4PsEOnl6mtlIvso=";
   };
 
   build-system = [ setuptools-scm ];
