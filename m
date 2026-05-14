From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminaltexteffects: 0.14.2 -> 0.15.0
Date: Thu, 14 May 2026 01:25:48 +0000
Message-ID: <519973.patch.eb629517cbbf@nixpkgs.nixlore.dev>
In-Reply-To: <519973@nixpkgs.nixlore.dev>
References: <519973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519973/commits/eb629517cbbf0d031d53eb33d408850e750cc179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/terminaltexteffects/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/terminaltexteffects/default.nix b/pkgs/development/python-modules/terminaltexteffects/default.nix
index 8eded8b9cb24..fbf04d9bd034 100644
--- a/pkgs/development/python-modules/terminaltexteffects/default.nix
+++ b/pkgs/development/python-modules/terminaltexteffects/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "terminaltexteffects";
-  version = "0.14.2";
+  version = "0.15.0";
   pyproject = true;
 
   # no tests on pypi, no tags on github
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ITyJnOS492Q9LQVorxROEnThHkST259bBDh70XwhdxQ=";
+    hash = "sha256-9LMchr+pQ9W/Oyxey/rqDeZe1KlRAoxA+OTLVO/QZDk=";
   };
 
   build-system = [ hatchling ];
