From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.scipp: use __structuredAttrs
Date: Tue, 20 Oct 2026 11:56:29 +0000
Message-ID: <576369.patch.0cafcfe8eb00@nixpkgs.nixlore.dev>
In-Reply-To: <576369@nixpkgs.nixlore.dev>
References: <576369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576369/commits/0cafcfe8eb00faa8a687ed37d2d5abc9a11f28e5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index 952fa153c020..59398c8c3a30 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   pname = "scipp";
   version = "26.9.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
