From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pattern-library: 1.5.0 -> 1.6.0
Date: Sun, 26 Jul 2026 05:13:50 +0000
Message-ID: <545843.patch.92f4b504c0df@nixpkgs.nixlore.dev>
In-Reply-To: <545843@nixpkgs.nixlore.dev>
References: <545843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545843/commits/92f4b504c0df0845b43365f2632ad797289eaaff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pattern-library/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-pattern-library/default.nix b/pkgs/development/python-modules/django-pattern-library/default.nix
index 8dddb5b7c971..2d546a82e310 100644
--- a/pkgs/development/python-modules/django-pattern-library/default.nix
+++ b/pkgs/development/python-modules/django-pattern-library/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "django-pattern-library";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "torchbox";
     repo = "django-pattern-library";
     tag = "v${version}";
-    hash = "sha256-urK34rlBU5GuEOlUtmJLGv6wlTP5H/RMAkwQu5S2Jbo=";
+    hash = "sha256-WLGoV9xj7MpUq5gzUz225Tz/TTqMyegyuwLNkHVqQFg=";
   };
 
   nativeBuildInputs = [ poetry-core ];
