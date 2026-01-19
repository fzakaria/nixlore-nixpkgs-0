From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.apache-beam: unpin objsize
Date: Mon, 19 Jan 2026 17:32:33 +0000
Message-ID: <481709.patch.7869d1a58b05@nixpkgs.nixlore.dev>
In-Reply-To: <481709@nixpkgs.nixlore.dev>
References: <481709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481709/commits/7869d1a58b05b7408cef211f648cf48a617cf6f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apache-beam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index ff12480ceb25..bb95937e0524 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -88,6 +88,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "grpcio"
     "jsonpickle"
+    "objsize"
 
     # As of apache-beam v2.55.1, the requirement is cloudpickle~=2.2.1, but
     # the current (2024-04-20) nixpkgs's pydot version is 3.0.0.
