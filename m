From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marimo: relax jedi bound
Date: Sat, 23 May 2026 16:56:44 +0000
Message-ID: <523410.patch.b86d80413be0@nixpkgs.nixlore.dev>
In-Reply-To: <523410@nixpkgs.nixlore.dev>
References: <523410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523410/commits/b86d80413be0ab3ba7ed607498210302ae8fcd9c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 5a078d19f18d..19d474d37815 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
+  pythonRelaxDeps = [ "jedi" ];
+
   dependencies = [
     click
     docutils
