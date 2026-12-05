From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-modelcluster: 6.5 -> 6.5.1
Date: Sat, 05 Dec 2026 09:16:26 +0000
Message-ID: <597858.patch.edbbe59351cd@nixpkgs.nixlore.dev>
In-Reply-To: <597858@nixpkgs.nixlore.dev>
References: <597858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597858/commits/edbbe59351cd8bf30ab7d907fa519dd3a9ae3183
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-modelcluster/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-modelcluster/default.nix b/pkgs/development/python-modules/django-modelcluster/default.nix
index 42162882aee1..89d1949d704c 100644
--- a/pkgs/development/python-modules/django-modelcluster/default.nix
+++ b/pkgs/development/python-modules/django-modelcluster/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "django-modelcluster";
-  version = "6.5";
+  version = "6.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wagtail";
     repo = "django-modelcluster";
     tag = "v${version}";
-    hash = "sha256-jIEiwWuC+sudUHsHuG975nxrlC2yKZN/QjdvMKEeL6s=";
+    hash = "sha256-ptKA8WS4Ekv+d+z0lzh7F/zMBAUP946Serc1/V4V+3Y=";
   };
 
   build-system = [ setuptools ];
