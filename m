From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glcontext: 3.1.0 -> 3.2.0
Date: Fri, 04 Dec 2026 03:48:51 +0000
Message-ID: <597327.patch.b27a68620fff@nixpkgs.nixlore.dev>
In-Reply-To: <597327@nixpkgs.nixlore.dev>
References: <597327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597327/commits/b27a68620fff5cb270ac772bb5a292db6df68be4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glcontext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glcontext/default.nix b/pkgs/development/python-modules/glcontext/default.nix
index e46b505ece16..173f7d401aab 100644
--- a/pkgs/development/python-modules/glcontext/default.nix
+++ b/pkgs/development/python-modules/glcontext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "glcontext";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "glcontext";
     tag = version;
-    hash = "sha256-9Tib0srQDm40ERDRGYFuaSEA9+sdUECWILtBWmZccOQ=";
+    hash = "sha256-rtQ4eAylxD1an0mnUJwx69J2mVdXlNAWWvt/B/aePLo=";
   };
 
   build-system = [ setuptools ];
