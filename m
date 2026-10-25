From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petl: 1.7.29 -> 1.8.0
Date: Sun, 25 Oct 2026 08:30:42 +0000
Message-ID: <578678.patch.7b64eeb347fc@nixpkgs.nixlore.dev>
In-Reply-To: <578678@nixpkgs.nixlore.dev>
References: <578678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578678/commits/7b64eeb347fc894df02916eeca26b9761a8db7ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index 6c3cf93d46b6..7edcc0d6aa25 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petl";
-  version = "1.7.29";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petl-developers";
     repo = "petl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1pfnjdosPN06eYJEY5ez8Ckngy0tNF5/5oLmSESBuNY=";
+    hash = "sha256-eyTKPuarkuZZ7HOzxEgQFv4zt8vRan06MM8rqU22Mq4=";
   };
 
   build-system = [
