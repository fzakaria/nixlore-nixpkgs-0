From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-otp-webauthn: 0.10.3 -> 0.11.0a5
Date: Tue, 22 Sep 2026 06:40:34 +0000
Message-ID: <565756.patch.e59a6fbd3d47@nixpkgs.nixlore.dev>
In-Reply-To: <565756@nixpkgs.nixlore.dev>
References: <565756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565756/commits/e59a6fbd3d471828d6cd65d6dd3edb4a7ae92fef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-otp-webauthn/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-otp-webauthn/default.nix b/pkgs/development/python-modules/django-otp-webauthn/default.nix
index 780945f11ac1..bb2b70613a8e 100644
--- a/pkgs/development/python-modules/django-otp-webauthn/default.nix
+++ b/pkgs/development/python-modules/django-otp-webauthn/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-otp-webauthn";
-  version = "0.10.3";
+  version = "0.11.0a5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Stormbase";
     repo = "django-otp-webauthn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BmbCC0Tf4Ghp/bjRc2q5efRx3MWR8tARiT4iMq51jP0=";
+    hash = "sha256-1CbgBiBH+lMaD6LhqWLNV/JMxCCZQ1o+g7OlEtN0nOE=";
   };
 
   build-system = [
