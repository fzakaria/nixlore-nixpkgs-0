From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pajgps-api: 0.4.1 -> 0.4.2
Date: Tue, 03 Nov 2026 22:54:07 +0000
Message-ID: <582868.patch.4d691271cdf8@nixpkgs.nixlore.dev>
In-Reply-To: <582868@nixpkgs.nixlore.dev>
References: <582868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582868/commits/4d691271cdf81116dc9ddf5d3897ae686be150d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pajgps-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pajgps-api/default.nix b/pkgs/development/python-modules/pajgps-api/default.nix
index 47b014c4b2e7..3ee9eb7af9c9 100644
--- a/pkgs/development/python-modules/pajgps-api/default.nix
+++ b/pkgs/development/python-modules/pajgps-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pajgps-api";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skipperro";
     repo = "pajgps-api";
     tag = finalAttrs.version;
-    hash = "sha256-aYi+VuU7wcQRepDY+bNRUT6EIDMh/zrAfdUC6xanirM=";
+    hash = "sha256-i3cEQmy8zr+fZBahY4tzj9jQg2EqwtMTD74JBKiq8aY=";
   };
 
   build-system = [ hatchling ];
