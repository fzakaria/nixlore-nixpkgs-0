From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intellifire4py: 4.5.4 -> 4.5.6
Date: Tue, 13 Oct 2026 09:45:51 +0000
Message-ID: <573546.patch.f391fb3b8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <573546@nixpkgs.nixlore.dev>
References: <573546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573546/commits/f391fb3b8a4ea81f75d15fcdcaabd6ffbfa883a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intellifire4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intellifire4py/default.nix b/pkgs/development/python-modules/intellifire4py/default.nix
index 4368f52202f6..597016f46117 100644
--- a/pkgs/development/python-modules/intellifire4py/default.nix
+++ b/pkgs/development/python-modules/intellifire4py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intellifire4py";
-  version = "4.5.4";
+  version = "4.5.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "intellifire4py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sWFC5TcVBgNS9U0UbU2dJV6c/gsO9Ghv7P/CbJQBb20=";
+    hash = "sha256-y+KotOo5ODD01q3tZLLU+b9NxvUMZk5/Z+XNIGZy8KI=";
   };
 
   build-system = [ hatchling ];
