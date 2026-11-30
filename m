From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.advent-of-code-data: 2.2.0 -> 2.2.1
Date: Mon, 30 Nov 2026 12:53:32 +0000
Message-ID: <595550.patch.dec51853d416@nixpkgs.nixlore.dev>
In-Reply-To: <595550@nixpkgs.nixlore.dev>
References: <595550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595550/commits/dec51853d416cd63575c0feabe0604388e207039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/advent-of-code-data/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/advent-of-code-data/default.nix b/pkgs/development/python-modules/advent-of-code-data/default.nix
index 2d65bc488d2b..7ec626ed13f9 100644
--- a/pkgs/development/python-modules/advent-of-code-data/default.nix
+++ b/pkgs/development/python-modules/advent-of-code-data/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "advent-of-code-data";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wimglenn";
     repo = "advent-of-code-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Oe+9Ur5O2GSRY7qB8oja7quJqEX/0yXKh4R5+N4kv7Q=";
+    hash = "sha256-MIyUak9631oi0zpobwUa9HDSrf1uwsSr+rRoPxrZoUU=";
   };
 
   build-system = [ setuptools ];
