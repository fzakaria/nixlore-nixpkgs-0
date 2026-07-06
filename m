From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fastapi: set strictDeps & __structuredAttrs
Date: Mon, 06 Jul 2026 13:09:18 +0000
Message-ID: <538958.patch.22ab7ac180af@nixpkgs.nixlore.dev>
In-Reply-To: <538958@nixpkgs.nixlore.dev>
References: <538958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538958/commits/22ab7ac180af00130df05c8fc03e65df72d42f4c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index af0831bb11ca..60dbe8fbfaf0 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage (finalAttrs: {
   pname = "fastapi";
   version = "0.139.0";
   pyproject = true;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
