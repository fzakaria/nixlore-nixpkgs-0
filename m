From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3amf: 0.8.11 -> 0.9.1
Date: Mon, 13 Jul 2026 22:48:58 +0000
Message-ID: <541619.patch.2d761406784e@nixpkgs.nixlore.dev>
In-Reply-To: <541619@nixpkgs.nixlore.dev>
References: <541619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541619/commits/2d761406784e6a055fe97016c39dafee9aa3bc5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
