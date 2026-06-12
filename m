From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osqp: 1.1.1 -> 1.1.3
Date: Fri, 12 Jun 2026 18:34:18 +0000
Message-ID: <531107.patch.d33f0ee2d791@nixpkgs.nixlore.dev>
In-Reply-To: <531107@nixpkgs.nixlore.dev>
References: <531107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531107/commits/d33f0ee2d791449a640c119f8cd482badd96926d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osqp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
index b5852c250ed5..e4acb47de4e9 100644
--- a/pkgs/development/python-modules/osqp/default.nix
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -49,14 +49,15 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "osqp";
-  version = "1.1.1";
+  version = "1.1.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "osqp";
     repo = "osqp-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v7Kyiu5L9/GvnJFx2e6G38hkQvFQeecZNy09NJRjuA0=";
+    hash = "sha256-xK7ljAwVwsmj84s5yxeU64nwT6N/Ec58aYjiUUOr4Ig=";
   };
 
   patches = [
