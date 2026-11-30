From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ghapi: 2.1.5 -> 2.1.6
Date: Mon, 30 Nov 2026 08:59:24 +0000
Message-ID: <595474.patch.0788fbda57d0@nixpkgs.nixlore.dev>
In-Reply-To: <595474@nixpkgs.nixlore.dev>
References: <595474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595474/commits/0788fbda57d0c3a20cb8d11d8a4e286f8817dea3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AnswerDotAI/ghapi/releases/tag/2.1.6
---
 pkgs/development/python-modules/ghapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index 6e679f7eeff4..0deffd2fa013 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ghapi";
-  version = "2.1.5";
+  version = "2.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "ghapi";
     tag = finalAttrs.version;
-    hash = "sha256-K5+m6MKBhX+v/IdAJQZ5s0YkKSELv3YV4PrE1RMfzGA=";
+    hash = "sha256-yjn7hxiunK2/IcCeCRgk4Z4Fvsh2pwWu/ozBqmBe+jI=";
   };
 
   build-system = [ setuptools ];
