From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geojson-pydantic: 2.1.1 -> 2.2.0
Date: Fri, 09 Oct 2026 12:42:46 +0000
Message-ID: <572110.patch.6fbad76a8302@nixpkgs.nixlore.dev>
In-Reply-To: <572110@nixpkgs.nixlore.dev>
References: <572110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572110/commits/6fbad76a83029942f659502e2f5094c609a22a03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geojson-pydantic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
index c918d0edad13..a73f05f2841e 100644
--- a/pkgs/development/python-modules/geojson-pydantic/default.nix
+++ b/pkgs/development/python-modules/geojson-pydantic/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "geojson-pydantic";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "developmentseed";
     repo = "geojson-pydantic";
     tag = finalAttrs.version;
-    hash = "sha256-XIhlZhHcBSIPGd+fFCA3CDnEoqoYvbEVmb+VFG22m5Q=";
+    hash = "sha256-XNSD54gNOVY7aXuw1cO0FGG3zTtecgZaWxC9KndyV9k=";
   };
 
   build-system = [ hatchling ];
