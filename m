From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pytz: 2026.3.1.20260727 -> 2026.6.0.20261031
Date: Wed, 08 Jul 2026 19:17:17 +0000
Message-ID: <539693.patch.64ada792aab8@nixpkgs.nixlore.dev>
In-Reply-To: <539693@nixpkgs.nixlore.dev>
References: <539693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539693/commits/64ada792aab8f4d6747a038d52740e675fd8bf4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index 28c62918d40c..a49d09d1a420 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pytz";
-  version = "2026.3.1.20260727";
+  version = "2026.6.0.20261031";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-Q2QHW2hn3RWyELuMHSlyfWCZFxKbRWAN7+HUs+2l7Lk=";
+    hash = "sha256-i1WZVfDGKPaBWYZcbySDX0MjxAekQINls2dqB0tSQmE=";
   };
 
   build-system = [ setuptools ];
