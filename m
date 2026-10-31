From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-phonenumber-field: 8.5.0 -> 9.0.0
Date: Sat, 31 Oct 2026 11:07:10 +0000
Message-ID: <581369.patch.e41a4acc6cf9@nixpkgs.nixlore.dev>
In-Reply-To: <581369@nixpkgs.nixlore.dev>
References: <581369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581369/commits/e41a4acc6cf96e3be9c669e7e066af7a10844cda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-phonenumber-field/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
index a0fca5c7e68f..951a7dac7860 100644
--- a/pkgs/development/python-modules/django-phonenumber-field/default.nix
+++ b/pkgs/development/python-modules/django-phonenumber-field/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-phonenumber-field";
-  version = "8.5.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-phonenumber-field";
     repo = "django-phonenumber-field";
     tag = finalAttrs.version;
-    hash = "sha256-hTrW7QeZPBsln9iHh9sV7JMQxdJ9cFcAq4ETyhxFGv0=";
+    hash = "sha256-7ZDTTAzfMhsTHB714mv/wA6WpAFToUgGftz0yfvVclQ=";
   };
 
   nativeBuildInputs = [ gettext ];
