From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-socketio: 5.6.1 -> 5.7.2
Date: Fri, 09 Oct 2026 06:57:57 +0000
Message-ID: <572031.patch.63526cb71ebd@nixpkgs.nixlore.dev>
In-Reply-To: <572031@nixpkgs.nixlore.dev>
References: <572031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572031/commits/63526cb71ebd7eade6230b6e3af384754e3288c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-socketio/default.nix b/pkgs/development/python-modules/flask-socketio/default.nix
index 687a049b79c2..a5469fa1502f 100644
--- a/pkgs/development/python-modules/flask-socketio/default.nix
+++ b/pkgs/development/python-modules/flask-socketio/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "flask-socketio";
-  version = "5.6.1";
+  version = "5.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "Flask-SocketIO";
     tag = "v${version}";
-    hash = "sha256-tTpogVhyMNLLtK3UDOtZD2m2zIbcIAc9Opa/1xdJRa8=";
+    hash = "sha256-nw7FnuQHR7UX8EOI2UezpmXXvbJkj5zrbDcFo9hdIaU=";
   };
 
   build-system = [ setuptools ];
