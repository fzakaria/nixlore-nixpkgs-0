From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.6 -> 1.19.7
Date: Tue, 24 Nov 2026 13:19:57 +0000
Message-ID: <592567.patch.727b1fc88538@nixpkgs.nixlore.dev>
In-Reply-To: <592567@nixpkgs.nixlore.dev>
References: <592567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592567/commits/727b1fc885385e1df6da2df843fcd8411fe8514e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index f8e9957836ca..eba557af2e7e 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.6";
+  version = "1.19.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZVui8Dz9r2CAGL20UQ9XW/HmuqfsqjtNOfVSIdjrVK8=";
+    hash = "sha256-6tLwogkV8R7A9lM9Gg1vDn1LxMB7yFxqTr2qSF/uKIM=";
   };
 
   build-system = [ hatchling ];
