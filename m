From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.widlparser: 1.4.0 -> 1.5.0
Date: Sun, 03 May 2026 14:05:43 +0000
Message-ID: <516119.patch.6a95c29c95ca@nixpkgs.nixlore.dev>
In-Reply-To: <516119@nixpkgs.nixlore.dev>
References: <516119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516119/commits/6a95c29c95ca7a420c0bb99abd39dc73b11513c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/widlparser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/widlparser/default.nix b/pkgs/development/python-modules/widlparser/default.nix
index 83c2bc8da79e..4d5a99223604 100644
--- a/pkgs/development/python-modules/widlparser/default.nix
+++ b/pkgs/development/python-modules/widlparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "widlparser";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plinss";
     repo = "widlparser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vYDldZH49GfNRjKh3x0DX05jYFOLQtA//7bw+B16O1M=";
+    hash = "sha256-vnXel2LT8dYjTypJf6TTB8btkdGC0ljeLJuY7WUE55I=";
   };
 
   build-system = [
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "widlparser" ];
 
-  # https://github.com/plinss/widlparser/blob/v1.4.0/.github/workflows/test.yml
+  # https://github.com/plinss/widlparser/blob/v1.5.0/.github/workflows/test.yml
   checkPhase = ''
     runHook preCheck
 
