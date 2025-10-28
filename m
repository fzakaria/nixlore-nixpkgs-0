From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.flask-dramatiq: relax on dramatiq
Date: Tue, 28 Oct 2025 12:43:13 +0000
Message-ID: <456442.patch.b80d5bb418d1@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/b80d5bb418d151a5f66758c0651c6a02b8c81cad
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index cded223066c1..3dece04ef7a3 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "dramatiq" ];
+
   dependencies = [ dramatiq ];
 
   nativeCheckInputs = [
