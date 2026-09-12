From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysatochip: 0.17.0 -> 0.18.0
Date: Sat, 12 Sep 2026 04:45:25 +0000
Message-ID: <562468.patch.5c8ffe5b73fa@nixpkgs.nixlore.dev>
In-Reply-To: <562468@nixpkgs.nixlore.dev>
References: <562468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562468/commits/5c8ffe5b73faec4a29272ef6c224b2820b5dfb9c
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysatochip/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
index e9aefac48077..8673fd0e3a2e 100644
--- a/pkgs/development/python-modules/pysatochip/default.nix
+++ b/pkgs/development/python-modules/pysatochip/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   certifi,
   cryptography,
-  ecdsa,
   pyaes,
   pyopenssl,
   pyscard,
@@ -12,19 +11,18 @@
 
 buildPythonPackage rec {
   pname = "pysatochip";
-  version = "0.17.0";
+  version = "0.18.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "toporin";
     repo = "pysatochip";
     tag = "v${version}";
-    hash = "sha256-9QenE9YpgrKwiN9kpS+KWdqFeba7AGXDneW5p+9/t1A=";
+    hash = "sha256-Axtxd/Jmdqo6JayCbDNk5wOToXT7/GlEKxWMC12mXyc=";
   };
 
   propagatedBuildInputs = [
     cryptography
-    ecdsa
     pyaes
     pyopenssl
     pyscard
