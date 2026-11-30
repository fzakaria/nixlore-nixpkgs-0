From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pytz: 2026.6.0.20261031 -> 2026.6.0.20261122
Date: Mon, 30 Nov 2026 06:09:29 +0000
Message-ID: <595401.patch.d1f608d590dd@nixpkgs.nixlore.dev>
In-Reply-To: <595401@nixpkgs.nixlore.dev>
References: <595401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595401/commits/d1f608d590dda083a09835aa30795c5525eeb947
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index a49d09d1a420..4ac211298559 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-pytz";
-  version = "2026.6.0.20261031";
+  version = "2026.6.0.20261122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-i1WZVfDGKPaBWYZcbySDX0MjxAekQINls2dqB0tSQmE=";
+    hash = "sha256-hj6Ajbq85gUHM6iTFdUG98xOyi8eld1Poqg8P5QWqkw=";
   };
 
   build-system = [ setuptools ];
