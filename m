From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirigera: 1.2.7 -> 1.4.0
Date: Sun, 11 Oct 2026 20:07:15 +0000
Message-ID: <572940.patch.c1bd0f3958f9@nixpkgs.nixlore.dev>
In-Reply-To: <572940@nixpkgs.nixlore.dev>
References: <572940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572940/commits/c1bd0f3958f9e2d9753c1fc7f613b1ab8cf44d88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dirigera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index 8eba00c3f3c5..9ed7b259b70f 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dirigera";
-  version = "1.2.7";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R8K32jTYIh6GW3WyGRUJWxwi7Elw0D0iX8flr422L5M=";
+    hash = "sha256-V3vANdCxlt9SCsU+apxGL8BWYyeMJxekGoYRM3da3tM=";
   };
 
   build-system = [ setuptools ];
