From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crispy-bootstrap5: 2026.3 -> 2026.9
Date: Tue, 08 Sep 2026 08:38:06 +0000
Message-ID: <561195.patch.ff2d23076fb9@nixpkgs.nixlore.dev>
In-Reply-To: <561195@nixpkgs.nixlore.dev>
References: <561195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561195/commits/ff2d23076fb99e2b946e7edde21c28440e7bd429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crispy-bootstrap5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crispy-bootstrap5/default.nix b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
index 51ec67263a57..6551e493140d 100644
--- a/pkgs/development/python-modules/crispy-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "crispy-bootstrap5";
-  version = "2026.3";
+  version = "2026.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-crispy-forms";
     repo = "crispy-bootstrap5";
     tag = version;
-    hash = "sha256-7XRb8KP0LSE78woqsU6mdbUAjxldWHY1vwfuBoLfsw0=";
+    hash = "sha256-tIBiW7PYg6ZC8/41OGbWyygccZwZXBNNKVDu1RqWdks=";
   };
 
   build-system = [ setuptools ];
