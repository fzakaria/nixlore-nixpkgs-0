From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-async-backend: 6.1.2 -> 6.1.5
Date: Tue, 10 Nov 2026 02:03:57 +0000
Message-ID: <585863.patch.addb236cabd3@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/addb236cabd359f8bbe9407822672d947eeff6c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-async/django-async-backend/compare/v6.1.2...v6.1.5

Changelog: https://github.com/django-async/django-async-backend/releases/tag/v6.1.5
---
 .../python-modules/django-async-backend/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-async-backend/default.nix b/pkgs/development/python-modules/django-async-backend/default.nix
index 1b7255ab157b..de8fad9fd0bd 100644
--- a/pkgs/development/python-modules/django-async-backend/default.nix
+++ b/pkgs/development/python-modules/django-async-backend/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-async-backend";
-  version = "6.1.2";
+  version = "6.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-async";
     repo = "django-async-backend";
     tag = "v${version}";
-    hash = "sha256-pfcqTtyV37bZFSZaRcFIt9cgR8XZ7PDijVC18lMziRU=";
+    hash = "sha256-kjR0IFQjjTS+2M+2SdzzyDLR/PQtWIU9eUYgLK9PIs8=";
   };
 
   postPatch = ''
