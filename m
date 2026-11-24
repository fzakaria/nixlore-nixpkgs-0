From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-bugbear: 26.11.9 -> 26.11.22
Date: Tue, 24 Nov 2026 00:29:27 +0000
Message-ID: <592351.patch.5a6e05fc23eb@nixpkgs.nixlore.dev>
In-Reply-To: <592351@nixpkgs.nixlore.dev>
References: <592351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592351/commits/5a6e05fc23eb50f67c40580bc6b076c27ed75434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index 9beae9f61508..094cd1a305cd 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.11.9";
+  version = "26.11.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-geiPStWS31/HlPfORjX9DKjhh9UecZlRON2+BZsuC4w=";
+    hash = "sha256-PdpgX/RHySM2Dwk4qMxl7OW6SN8P7Ak/V0c9MOZAmUk=";
   };
 
   build-system = [ setuptools ];
