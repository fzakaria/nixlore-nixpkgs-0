From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-registration: 5.1.0 -> 5.2.1
Date: Sat, 23 Aug 2025 19:19:30 +0000
Message-ID: <436268.patch.a5f2ee94980d@nixpkgs.nixlore.dev>
In-Reply-To: <436268@nixpkgs.nixlore.dev>
References: <436268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436268/commits/a5f2ee94980d2c5dedb66393f7e8e2532dfd97ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-registration/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
index b2fb52042cf8..4aa4f65c940a 100644
--- a/pkgs/development/python-modules/django-registration/default.nix
+++ b/pkgs/development/python-modules/django-registration/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-registration";
-  version = "5.1.0";
+  version = "5.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ubernostrum";
     repo = "django-registration";
     tag = version;
-    hash = "sha256-02kAZXxzTdLBvgff+WNUww2k/yGqxIG5gv8gXy9z7KE=";
+    hash = "sha256-k7r4g+iCdAwAUNQdbtxzS5kqgAavEBAJERSWgXvbXqg=";
   };
 
   build-system = [ pdm-backend ];
