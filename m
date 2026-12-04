From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2026-10-12 -> 0-unstable-2026-12-01
Date: Fri, 04 Dec 2026 06:06:49 +0000
Message-ID: <597359.patch.a163acba4208@nixpkgs.nixlore.dev>
In-Reply-To: <597359@nixpkgs.nixlore.dev>
References: <597359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597359/commits/a163acba4208b26e23405c927afac3454b1dc24c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index bd85cc15e1eb..711642e8bc3a 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2026-10-12";
+  version = "0-unstable-2026-12-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "a5b5b0435705b4bdc30e291e827a7c11cc15bd1a";
-    hash = "sha256-jP2gxWzKCZAF4tnvb45dqsh1WpGVGfi5xOTH6zwzftY=";
+    rev = "a6e25634d9bd6b4276929196505145453ba01922";
+    hash = "sha256-9qKjE+Y8bn8TjygjihVksRpQLKpRAtrdjQnoiZtNTeQ=";
   };
 
   postPatch = ''
