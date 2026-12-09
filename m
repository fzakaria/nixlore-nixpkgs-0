From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-pyocd: 0.3.10 -> 0.3.12
Date: Wed, 09 Dec 2026 17:31:10 +0000
Message-ID: <599939.patch.f7e9ebb4da31@nixpkgs.nixlore.dev>
In-Reply-To: <599939@nixpkgs.nixlore.dev>
References: <599939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599939/commits/f7e9ebb4da3148b5ed41e03b1b5abf9398f3bf49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-pyocd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index be25a3c09202..b463fe8c32ee 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "spsdk-pyocd";
-  version = "0.3.10";
+  version = "0.3.12";
   pyproject = true;
 
   # Latest tag missing on GitHub
   src = fetchPypi {
     pname = "spsdk_pyocd";
     inherit version;
-    hash = "sha256-JKXrhhTyLFMNs4zZDC3Ke4xWvx33fAMsWNSrfaY5CW8=";
+    hash = "sha256-EKzfy2CA90jNm15NABf1wiL0pAS+xOmtl3kCYXg9tRM=";
   };
 
   build-system = [
