From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.echo: 0.16.0 -> 0.17.0
Date: Sun, 22 Nov 2026 04:25:48 +0000
Message-ID: <591583.patch.afde2ee8095d@nixpkgs.nixlore.dev>
In-Reply-To: <591583@nixpkgs.nixlore.dev>
References: <591583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591583/commits/afde2ee8095d56b22b23c3d638c18ff9d884e2ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index c48188ad678a..30fde43c0ce6 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "echo";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glue-viz";
     repo = "echo";
     tag = "v${version}";
-    hash = "sha256-ET8KZH6ggsU2XJnHFGx78Ypdv3SF4kESiXWBRUttuLY=";
+    hash = "sha256-XbRd7lxRjHmYlZlN3VS31IADw97tTgzZx3Mua1IH1bA=";
   };
 
   build-system = [
