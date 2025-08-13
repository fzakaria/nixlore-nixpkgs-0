From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-choices-field: 2.3.0 -> 3.1.1
Date: Wed, 13 Aug 2025 15:16:43 +0000
Message-ID: <433422.patch.ed48b2d0f4b6@nixpkgs.nixlore.dev>
In-Reply-To: <433422@nixpkgs.nixlore.dev>
References: <433422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433422/commits/ed48b2d0f4b669cbe7011b40e16e73383b3b48d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-choices-field/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-choices-field/default.nix b/pkgs/development/python-modules/django-choices-field/default.nix
index ea115e5c6258..173281ebf8a0 100644
--- a/pkgs/development/python-modules/django-choices-field/default.nix
+++ b/pkgs/development/python-modules/django-choices-field/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-choices-field";
-  version = "2.3.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bellini666";
     repo = "django-choices-field";
     rev = "v${version}";
-    hash = "sha256-2oLMUM/aE4aY0eEU+CLIjTNQJAMUt/GK5Fw26QN7t34=";
+    hash = "sha256-BMixvSq8ulYSMkjhRpnTFaJXbQDr6+BUxZx+iCcXJ0g=";
   };
 
   build-system = [ poetry-core ];
