From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pghistory: 3.9.0 -> 3.9.1
Date: Mon, 15 Dec 2025 22:57:54 +0000
Message-ID: <471175.patch.833f542a29fe@nixpkgs.nixlore.dev>
In-Reply-To: <471175@nixpkgs.nixlore.dev>
References: <471175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471175/commits/833f542a29fe0af25ff62f726e20a68b13c9a3a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-pghistory/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-pghistory/default.nix b/pkgs/development/python-modules/django-pghistory/default.nix
index b90a22ae0246..0847f5336713 100644
--- a/pkgs/development/python-modules/django-pghistory/default.nix
+++ b/pkgs/development/python-modules/django-pghistory/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-pghistory";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Opus10";
     repo = "django-pghistory";
     tag = version;
-    hash = "sha256-v0Qya5IuRA2nD8LjVEtliDRL9Qxnanod6WhPCu5RJ90=";
+    hash = "sha256-8irD4crkczaZfMvajgMQBkksJ2wdomI3kUC6T6IU1as=";
   };
 
   build-system = [
