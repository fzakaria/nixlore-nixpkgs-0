From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.soupsieve: 2.8.4 -> 2.9.2
Date: Wed, 02 Dec 2026 12:56:59 +0000
Message-ID: <596593.patch.d1528d7a8b9d@nixpkgs.nixlore.dev>
In-Reply-To: <596593@nixpkgs.nixlore.dev>
References: <596593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596593/commits/d1528d7a8b9db0c836417b778557fa6d68772809
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-85999 and CVE-2026-86000.

Changelog: https://facelessuser.github.io/soupsieve/about/changelog/

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 672ed0cc76702c6cb419f596bf5b33f8cc569b0a)
---
 pkgs/development/python-modules/soupsieve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soupsieve/default.nix b/pkgs/development/python-modules/soupsieve/default.nix
index c0f30c8e2380..c528e5086e85 100644
--- a/pkgs/development/python-modules/soupsieve/default.nix
+++ b/pkgs/development/python-modules/soupsieve/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "soupsieve";
-  version = "2.8.4";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4SH9Aul1xpXk6eh3Sl7jXXRxS1kweGjcxTGa0tnjMo4=";
+    hash = "sha256-SlXYzxWKnC5Yf6SSLxu7kdaKyCni1vJUA6hXR8cdr3Q=";
   };
 
   nativeBuildInputs = [ hatchling ];
