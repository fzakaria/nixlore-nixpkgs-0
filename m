From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.django-auditlog: 3.2.1 -> 3.3.0
Date: Sun, 05 Oct 2025 11:01:20 +0000
Message-ID: <448810.patch.5a28164394b7@nixpkgs.nixlore.dev>
In-Reply-To: <448810@nixpkgs.nixlore.dev>
References: <448810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448810/commits/5a28164394b7a62d69b89b89d28943fdfc895d86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/django-auditlog/compare/v3.2.1...v3.3.0

Changelog: https://github.com/jazzband/django-auditlog/blob/v3.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/django-auditlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 61b66c736806..ca505c3114e0 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "django-auditlog";
-  version = "3.2.1";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-auditlog";
     tag = "v${version}";
-    hash = "sha256-159p82PT3za3wp2XhekGxy+NYxLyQfAyUOyhDjyr2CI=";
+    hash = "sha256-ZOCLlS9SUY8W3jfA+51gy5yUchJr+rpBzH+Sx1G/kUM=";
   };
 
   nativeBuildInputs = [
