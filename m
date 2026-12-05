From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-socketio: 5.18.1 -> 5.19.0
Date: Sat, 05 Dec 2026 08:02:16 +0000
Message-ID: <597838.patch.82ea77f9e040@nixpkgs.nixlore.dev>
In-Reply-To: <597838@nixpkgs.nixlore.dev>
References: <597838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597838/commits/82ea77f9e0408c7c4be1a5dfdf266d269bf566c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index a33bceed7a13..1480bcf93fb6 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "python-socketio";
-  version = "5.18.1";
+  version = "5.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-socketio";
     tag = "v${version}";
-    hash = "sha256-6JvfpOHpHWLsZBdOgtNTO7jihNRbIlVhcoQldJZVsD0=";
+    hash = "sha256-OBa+keXX1L5dvt0jxid1yw9P5tUA21ZLntZNroxXgkI=";
   };
 
   build-system = [ setuptools ];
