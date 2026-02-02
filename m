From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.incomfort-client: 0.6.11 -> 0.6.12
Date: Mon, 02 Feb 2026 23:20:38 +0000
Message-ID: <486414.patch.a3c96e1c4bed@nixpkgs.nixlore.dev>
In-Reply-To: <486414@nixpkgs.nixlore.dev>
References: <486414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486414/commits/a3c96e1c4bed375067f8724662b4332e793aa9e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zxdavb/incomfort-client/compare/v0.6.11...v0.6.12

Changelog: https://github.com/jbouwh/incomfort-client/releases/tag/v0.6.12
---
 pkgs/development/python-modules/incomfort-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index 138cf9286f28..56dbcf0f54c7 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "incomfort-client";
-  version = "0.6.11";
+  version = "0.6.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "incomfort-client";
     tag = "v${version}";
-    hash = "sha256-HCawa+eFpC0t/dC8fQ+teMaPpuxrYBprEV8SxnhZ1ls=";
+    hash = "sha256-5IP0R7NI+TXBOPwDZ26inVC6YxhYozo4ZM/V7w73EvQ=";
   };
 
   build-system = [ poetry-core ];
