From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-upgrade: 1.22.2 -> 1.25.0
Date: Tue, 19 Aug 2025 09:22:20 +0000
Message-ID: <434943.patch.f70dae752360@nixpkgs.nixlore.dev>
In-Reply-To: <434943@nixpkgs.nixlore.dev>
References: <434943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434943/commits/f70dae7523600a38b8ae6dc62dfe26bb4171122b
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/django-upgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dj/django-upgrade/package.nix b/pkgs/by-name/dj/django-upgrade/package.nix
index 01d6a65956b5..edf7b8d3d173 100644
--- a/pkgs/by-name/dj/django-upgrade/package.nix
+++ b/pkgs/by-name/dj/django-upgrade/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "django-upgrade";
-  version = "1.22.2";
+  version = "1.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "django-upgrade";
     tag = version;
-    hash = "sha256-QhowVqvN1kODKFLp2uA9CXLWqNJl1p5kC5z4rjRqKNk=";
+    hash = "sha256-Y49GNAc1RFGcjQbZhKzf71KxCcPJT4jPhpjq1HvIBWU=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -33,7 +33,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Automatically upgrade your Django projects";
     homepage = "https://github.com/adamchainz/django-upgrade";
-    changelog = "https://github.com/adamchainz/django-upgrade/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/adamchainz/django-upgrade/blob/${version}/docs/changelog.rst";
     mainProgram = "django-upgrade";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kalekseev ];
