From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybcj: 1.0.3 -> 1.0.2
Date: Sat, 23 Aug 2025 18:31:50 +0000
Message-ID: <436261.patch.1b975537d125@nixpkgs.nixlore.dev>
In-Reply-To: <436261@nixpkgs.nixlore.dev>
References: <436261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436261/commits/1b975537d125977bd07fa1ff03a0dd29d55b61ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybcj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index c82a9bff2a95..4294c574cf76 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pybcj";
-  version = "1.0.3";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "miurahr";
     repo = "pybcj";
     tag = "v${version}";
-    hash = "sha256-ExSt7E7ZaVEa0NwAQHU0fOaXJW9jYmEUUy/1iUilGz8=";
+    hash = "sha256-2hNkOEnNmzyzzSMr2qxIcFxMjcNndwTLLgVGBnKhNtQ=";
   };
 
   build-system = [
