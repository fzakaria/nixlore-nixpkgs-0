From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.egauge-async: 0.4.0 -> 0.5.0
Date: Fri, 15 May 2026 20:20:51 +0000
Message-ID: <520618.patch.633beb829f97@nixpkgs.nixlore.dev>
In-Reply-To: <520618@nixpkgs.nixlore.dev>
References: <520618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520618/commits/633beb829f978a72f290c23f365449098df3cd5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/egauge-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/egauge-async/default.nix b/pkgs/development/python-modules/egauge-async/default.nix
index efc63ec440dc..21ef85108919 100644
--- a/pkgs/development/python-modules/egauge-async/default.nix
+++ b/pkgs/development/python-modules/egauge-async/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "egauge-async";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neggert";
     repo = "egauge-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VESByB7TwB8jjvRMeNGIzJYurKGS4OqDYTw9f1QTyX8=";
+    hash = "sha256-MbOjyHxCZpJDZIRyWShk2+X1Di8zX4JjyEpLUnHfdzE=";
   };
 
   build-system = [
