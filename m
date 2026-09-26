From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.publicsuffixlist: 1.0.2.20260919 -> 1.0.2.20260922
Date: Sat, 26 Sep 2026 08:38:56 +0000
Message-ID: <567095.patch.e6ae72ad7f57@nixpkgs.nixlore.dev>
In-Reply-To: <567095@nixpkgs.nixlore.dev>
References: <567095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567095/commits/e6ae72ad7f57a4110a4ad14a89600001ab0dbafa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.0.2.20260922-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 8ca7c197e5f1..775cff62e0aa 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.0.2.20260919";
+  version = "1.0.2.20260922";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-2Tg+UQ40ZP3kR4udD5eiSRG2wr05eqFJyEqIU06Y4+s=";
+    hash = "sha256-9HF4StuEM32blunSN/qn8L+Ul71/RMxP5SFAqDT9ADU=";
   };
 
   postPatch = ''
