From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.apache-beam: unpin beartype
Date: Mon, 19 Jan 2026 17:28:35 +0000
Message-ID: <481705.patch.772c99b635de@nixpkgs.nixlore.dev>
In-Reply-To: <481705@nixpkgs.nixlore.dev>
References: <481705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481705/commits/772c99b635de1053ca01201991f20c20275d0759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index ff12480ceb25..f7e3d3d69e1f 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -86,6 +86,7 @@ buildPythonPackage rec {
   '';
 
   pythonRelaxDeps = [
+    "beartype"
     "grpcio"
     "jsonpickle"
 
