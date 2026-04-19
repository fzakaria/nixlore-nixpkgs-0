From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add pyzmq to Python module dependencies
Date: Sun, 19 Apr 2026 11:44:40 +0000
Message-ID: <511368.patch.e2dd21b54cc4@nixpkgs.nixlore.dev>
In-Reply-To: <511368@nixpkgs.nixlore.dev>
References: <511368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511368/commits/e2dd21b54cc4b6c397d8c24774c49b04adab127a
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marimo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index b03f68d90b3e..bfd9a7fe1d26 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -20,6 +20,7 @@
   pygments,
   pymdown-extensions,
   pyyaml,
+  pyzmq,
   ruff,
   starlette,
   tomlkit,
@@ -56,6 +57,7 @@ buildPythonPackage rec {
     pygments
     pymdown-extensions
     pyyaml
+    pyzmq
     ruff
     starlette
     tomlkit
