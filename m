From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.egauge-async: 0.5.0 -> 0.6.0
Date: Tue, 17 Nov 2026 01:18:23 +0000
Message-ID: <589274.patch.e7f83cfac4af@nixpkgs.nixlore.dev>
In-Reply-To: <589274@nixpkgs.nixlore.dev>
References: <589274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589274/commits/e7f83cfac4afe2b7705ab451e20194bc1d027e04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/egauge-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/egauge-async/default.nix b/pkgs/development/python-modules/egauge-async/default.nix
index 21ef85108919..d1081ea0f64a 100644
--- a/pkgs/development/python-modules/egauge-async/default.nix
+++ b/pkgs/development/python-modules/egauge-async/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "egauge-async";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neggert";
     repo = "egauge-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MbOjyHxCZpJDZIRyWShk2+X1Di8zX4JjyEpLUnHfdzE=";
+    hash = "sha256-Yl3W3KIoV9Yoq1rMFLGKO7LWrjDYBoWlNpcczaAKn+M=";
   };
 
   build-system = [
