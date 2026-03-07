From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crispy-bootstrap5: 2025.6 -> 2026.3
Date: Sat, 07 Mar 2026 13:39:13 +0000
Message-ID: <497561.patch.fe85afd33524@nixpkgs.nixlore.dev>
In-Reply-To: <497561@nixpkgs.nixlore.dev>
References: <497561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497561/commits/fe85afd33524b290dcfaf593a3f92fd2c427cc32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crispy-bootstrap5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crispy-bootstrap5/default.nix b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
index c5ca1a7cf7c7..51ec67263a57 100644
--- a/pkgs/development/python-modules/crispy-bootstrap5/default.nix
+++ b/pkgs/development/python-modules/crispy-bootstrap5/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "crispy-bootstrap5";
-  version = "2025.6";
+  version = "2026.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-crispy-forms";
     repo = "crispy-bootstrap5";
     tag = version;
-    hash = "sha256-/WQ6GgwhIdFI/515WU2X0EPR0i9nplR7QDa/fBINJLU=";
+    hash = "sha256-7XRb8KP0LSE78woqsU6mdbUAjxldWHY1vwfuBoLfsw0=";
   };
 
   build-system = [ setuptools ];
