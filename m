From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-dramatiq: 0.6.0 -> 0.5.0
Date: Sun, 31 Aug 2025 12:12:59 +0000
Message-ID: <438874.patch.e07b2d9e9262@nixpkgs.nixlore.dev>
In-Reply-To: <438874@nixpkgs.nixlore.dev>
References: <438874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438874/commits/e07b2d9e9262c1a6bfef6148d568e19b6f55adc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-dramatiq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 7ee16fbd9423..2158dddb542f 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage {
   pname = "flask-dramatiq";
-  version = "0.6.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
