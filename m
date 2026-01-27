From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pydexcom: 0.5.0 -> 0.5.1
Date: Tue, 27 Jan 2026 10:53:16 +0000
Message-ID: <484342.patch.a41d52a8d41b@nixpkgs.nixlore.dev>
In-Reply-To: <484342@nixpkgs.nixlore.dev>
References: <484342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484342/commits/a41d52a8d41b43ce9f463e547a7a575f21c685e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gagebenne/pydexcom/compare/0.5.0...0.5.1

Changelog: https://github.com/gagebenne/pydexcom/releases/tag/0.5.1
---
 pkgs/development/python-modules/pydexcom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydexcom/default.nix b/pkgs/development/python-modules/pydexcom/default.nix
index da88fad14d0e..26ca55ddf32c 100644
--- a/pkgs/development/python-modules/pydexcom/default.nix
+++ b/pkgs/development/python-modules/pydexcom/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pydexcom";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gagebenne";
     repo = "pydexcom";
     tag = version;
-    hash = "sha256-IqSZZHe5epcgO2uoIsGkNaac3+UplHzqEcFWTzwAqPg=";
+    hash = "sha256-u94OI45PmofPLpuJUpjbvGLla+mJEHy1t6/4fiI6+zc=";
   };
 
   build-system = [
