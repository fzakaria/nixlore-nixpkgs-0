From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava-dashboards: 2.0.3 -> 2.1.0
Date: Mon, 07 Dec 2026 18:38:59 +0000
Message-ID: <598878.patch.bcc2d8e6f446@nixpkgs.nixlore.dev>
In-Reply-To: <598878@nixpkgs.nixlore.dev>
References: <598878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598878/commits/bcc2d8e6f44639899b13bff8b757badec899dcf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava-dashboards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
index f8ba161c4754..7aa064d6944a 100644
--- a/pkgs/development/python-modules/fava-dashboards/default.nix
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "fava-dashboards";
-  version = "2.0.3";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreasgerstmayr";
     repo = "fava-dashboards";
     tag = "v${version}";
-    hash = "sha256-6Z4PRYful7FFCEWm5uQX0EiVZfpm8qpOiKR9cho2rB0=";
+    hash = "sha256-rzJ1pXRu0fuJx9JJVgarGvgobqeE6vKaPgUnp6H5DLI=";
   };
 
   build-system = [
