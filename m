From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-ical: 1.9.2 -> 1.10.0
Date: Sun, 29 Nov 2026 19:42:35 +0000
Message-ID: <595189.patch.56274e29888e@nixpkgs.nixlore.dev>
In-Reply-To: <595189@nixpkgs.nixlore.dev>
References: <595189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595189/commits/56274e29888e3df13e839611c8508750381a1887
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-ical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-ical/default.nix b/pkgs/development/python-modules/django-ical/default.nix
index 13f3986e99e0..2c1965131389 100644
--- a/pkgs/development/python-modules/django-ical/default.nix
+++ b/pkgs/development/python-modules/django-ical/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-ical";
-  version = "1.9.2";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-ical";
     tag = finalAttrs.version;
-    hash = "sha256-DUe0loayGcUS7MTyLn+g0KBxbIY7VsaoQNHGSMbMI3U=";
+    hash = "sha256-gV5jFuUB/Yd6q8Q3F8zfZQ01JdJ29CxF+Rn3fK+KkAg=";
   };
 
   build-system = [ setuptools-scm ];
