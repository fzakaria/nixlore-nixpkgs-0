From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwlf: 2.5.2 -> .2.5.0
Date: Fri, 08 May 2026 08:32:57 +0000
Message-ID: <517983.patch.bd7dcc9877bd@nixpkgs.nixlore.dev>
In-Reply-To: <517983@nixpkgs.nixlore.dev>
References: <517983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517983/commits/bd7dcc9877bd87d3f75cd57055a9bef688387f5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwlf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 43d1c65594b4..1d98ed4eb42c 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pwlf";
-  version = "2.5.2";
+  version = ".2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${version}";
-    hash = "sha256-gN4AOmtezJ1310TVcKLsJ6rOtv0rGkQ6LjVluIeYEGQ=";
+    hash = "sha256-3eeVFXmdbuAYVTl3iK58LXfe+ZOx+mt5GzWLxsvTfEI=";
   };
 
   nativeBuildInputs = [
