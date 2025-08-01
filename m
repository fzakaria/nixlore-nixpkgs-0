From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.backtesting: 0.6.4 -> 0.6.5
Date: Fri, 01 Aug 2025 10:10:48 +0000
Message-ID: <430075.patch.f49ac123c688@nixpkgs.nixlore.dev>
In-Reply-To: <430075@nixpkgs.nixlore.dev>
References: <430075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430075/commits/f49ac123c688e8252a5f686b5710469d2e5d3096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/backtesting/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backtesting/default.nix b/pkgs/development/python-modules/backtesting/default.nix
index 4229d9cc1229..30465758ac29 100644
--- a/pkgs/development/python-modules/backtesting/default.nix
+++ b/pkgs/development/python-modules/backtesting/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "backtesting";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8Xasb7VG39XXQ/A47lgkYk5Vo4pJPE3Vghcxt0yGeq4=";
+    hash = "sha256-c4od7ij8U98u2jXqLy0aHDfdugHfFCI/yeh9gKHvvC4=";
   };
 
   build-system = [
