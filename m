From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261129 -> 1.1.2.20261130
Date: Tue, 01 Dec 2026 07:50:32 +0000
Message-ID: <595993.patch.5e6acd5f04f7@nixpkgs.nixlore.dev>
In-Reply-To: <595993@nixpkgs.nixlore.dev>
References: <595993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595993/commits/5e6acd5f04f7cee23c74fd6e0eccc6b22f58ab53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261130-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 6ffd3226598e..7c0e272451a4 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261129";
+  version = "1.1.2.20261130";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-P3ZqJ8EhnRSC3YR/T53dJmlOXD8AuznXdAnAZ9ePAr0=";
+    hash = "sha256-PY1BUKfb7mk9lW0PawiyjRtCIeJB5h7TB7hFeVNbNPk=";
   };
 
   postPatch = ''
