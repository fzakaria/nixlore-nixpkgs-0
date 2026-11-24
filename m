From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiorwlock: 1.5.1 -> 1.6.0
Date: Tue, 24 Nov 2026 21:59:19 +0000
Message-ID: <592715.patch.276933b11753@nixpkgs.nixlore.dev>
In-Reply-To: <592715@nixpkgs.nixlore.dev>
References: <592715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592715/commits/276933b117537575c9de927e7f598e39953ccbb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorwlock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
index 54866824db95..f0733543a1d6 100644
--- a/pkgs/development/python-modules/aiorwlock/default.nix
+++ b/pkgs/development/python-modules/aiorwlock/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiorwlock";
-  version = "1.5.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiorwlock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+favszX1mVuuLWqKCIk+i5frX+y2kOArAUVIAJG1otY=";
+    hash = "sha256-8bphLyarlnAlUKEkcuRzcbAJgA7XcC+pqNhUYd4+xak=";
   };
 
   build-system = [ poetry-core ];
