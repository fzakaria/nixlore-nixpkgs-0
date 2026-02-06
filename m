From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.langchain-classic: pin to pytest 8.3
Date: Fri, 06 Feb 2026 16:14:16 +0000
Message-ID: <487673.patch.e6400ec84d49@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/e6400ec84d499b3fbecbaa7464433d26ed8eb0af
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets marks on fixtures, which errors out on pytest 9.
---
 pkgs/development/python-modules/langchain-classic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 55b1d910d58f..b6302540fc5d 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -30,7 +30,7 @@
   pytest-mock,
   pytest-socket,
   pytest-xdist,
-  pytestCheckHook,
+  pytest8_3CheckHook,
   requests-mock,
   responses,
   syrupy,
@@ -88,7 +88,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-socket
     pytest-xdist
-    pytestCheckHook
+    pytest8_3CheckHook
     requests-mock
     responses
     syrupy
