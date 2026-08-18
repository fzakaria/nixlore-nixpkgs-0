From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.py3amf: 0.8.11 -> 0.9.1
Date: Tue, 18 Aug 2026 19:11:52 +0000
Message-ID: <554025.patch.4ce20a18ab8e@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/4ce20a18ab8e001387de7c3f66624a604ce64d39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/StdCarrot/Py3AMF/compare/v0.8.11...v0.9.1

Changelog: https://github.com/StdCarrot/Py3AMF/blob/refs/tags/v0.9.1/CHANGES.txt
---
 pkgs/development/python-modules/py3amf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py3amf/default.nix b/pkgs/development/python-modules/py3amf/default.nix
index 725f4ca951e1..9a13e536f7ae 100644
--- a/pkgs/development/python-modules/py3amf/default.nix
+++ b/pkgs/development/python-modules/py3amf/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "py3amf";
-  version = "0.8.11";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StdCarrot";
     repo = "Py3AMF";
     tag = "v${version}";
-    hash = "sha256-9zuHh5+ggIjv1LcjpBNHy2yh09KsFpxUdGrtKGm94Zg=";
+    hash = "sha256-cRazP6HtE0hjGzdit/XCPuwwLtn7SiKF6pm4lgEkB2I=";
   };
 
   build-system = [
