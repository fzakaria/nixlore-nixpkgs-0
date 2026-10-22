From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mfa3: 1.1.1 -> 1.1.2
Date: Thu, 22 Oct 2026 21:29:34 +0000
Message-ID: <577539.patch.1dcf46042ed0@nixpkgs.nixlore.dev>
In-Reply-To: <577539@nixpkgs.nixlore.dev>
References: <577539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577539/commits/1dcf46042ed08c91526abbe598eeb910c5157eef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mfa3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mfa3/default.nix b/pkgs/development/python-modules/django-mfa3/default.nix
index 37ad25ccc63b..9ee6abf3b6a0 100644
--- a/pkgs/development/python-modules/django-mfa3/default.nix
+++ b/pkgs/development/python-modules/django-mfa3/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-mfa3";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xi";
     repo = "django-mfa3";
     tag = version;
-    hash = "sha256-uVlDEfkM2+XYHL6hjA/ieuls12fZKzh9ZMSMPZ5O3aY=";
+    hash = "sha256-D/ESe2QbEGUxUfL1Dp6JlphqbixtJTC4PWq+9tU6oyw=";
   };
 
   build-system = [ setuptools ];
