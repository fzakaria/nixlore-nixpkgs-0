From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.generic: 1.1.6 -> 1.1.7
Date: Tue, 10 Mar 2026 13:08:27 +0000
Message-ID: <498533.patch.ff5e8e10a08c@nixpkgs.nixlore.dev>
In-Reply-To: <498533@nixpkgs.nixlore.dev>
References: <498533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498533/commits/ff5e8e10a08c007399d22c159fcce6c317bab0fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index d17753e95ae8..18b0a6f56c54 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "generic";
-  version = "1.1.6";
+  version = "1.1.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CFtkkGjFjvM4WsYz08nmik61eM5S71GT+Rh+nI8mZ1k=";
+    hash = "sha256-0U2uZihULrCEQ0WI01B1bIjy8wx+I0itX8+gH723zu0=";
   };
 
   build-system = [ poetry-core ];
