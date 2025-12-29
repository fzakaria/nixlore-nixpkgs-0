From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-core: 1.2.2 -> 1.2.5
Date: Mon, 29 Dec 2025 13:50:00 +0000
Message-ID: <475046.patch.196e7e1aa3c1@nixpkgs.nixlore.dev>
In-Reply-To: <475046@nixpkgs.nixlore.dev>
References: <475046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475046/commits/196e7e1aa3c1887409bf4c141bf7a2fde3ad4607
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-68664.
https://github.com/langchain-ai/langchain/security/advisories/GHSA-c67j-w6g6-q2cm

Changes:
https://github.com/langchain-ai/langchain/releases/tag/langchain-core%3D%3D1.2.5
https://github.com/langchain-ai/langchain/releases/tag/langchain-core%3D%3D1.2.4
https://github.com/langchain-ai/langchain/releases/tag/langchain-core%3D%3D1.2.3
---
 pkgs/development/python-modules/langchain-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 26127cddb86a..816bffad7642 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "1.2.2";
+  version = "1.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-WJITm+8XIqezr/2U8HpE0J4hYdzg2Z6tw8b5s6SF6m0=";
+    hash = "sha256-gHIJO5O9AxtROdDuo2UhdkW6p3+4dOJaO6iKelA26gE=";
   };
 
   sourceRoot = "${src.name}/libs/core";
