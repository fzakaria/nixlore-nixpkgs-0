From: "XlNTARO" <dmitrolutianskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] pypy3: fix mainProgram attribute for nix run
Date: Sun, 14 Jun 2026 00:12:22 +0000
Message-ID: <531500.patch.47e5bac99a97@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/47e5bac99a97c1a10d6dec5a041e8927ccd76722
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/pypy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index df4de47e13f2..dc27dd608c2a 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -392,7 +392,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.pypy.org/";
     changelog = "https://doc.pypy.org/release-v${version}.html";
     description = "Fast, compliant alternative implementation of the Python language (${pythonVersion})";
-    mainProgram = "pypy";
+    mainProgram = executable;
     license = lib.licenses.mit;
     platforms = [
       "aarch64-linux"
