From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-ownet: 0.0.4 -> 0.0.5
Date: Mon, 10 Nov 2025 16:30:07 +0000
Message-ID: <460395.patch.9adf8141845e@nixpkgs.nixlore.dev>
In-Reply-To: <460395@nixpkgs.nixlore.dev>
References: <460395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460395/commits/9adf8141845e73c2885a13b2a2d59bcd1fdc11f5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/aio-ownet/compare/v0.0.4...v0.0.5

Changelog: https://github.com/hacf-fr/aio-ownet/releases/tag/v0.0.5
---
 pkgs/development/python-modules/aio-ownet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-ownet/default.nix b/pkgs/development/python-modules/aio-ownet/default.nix
index 80b3fbbdab26..71a3e1b8e207 100644
--- a/pkgs/development/python-modules/aio-ownet/default.nix
+++ b/pkgs/development/python-modules/aio-ownet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aio-ownet";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "aio-ownet";
     tag = "v${version}";
-    hash = "sha256-XaulcBrFLu8YsfaYQsZfUBHnw0H5qX6itdgsiW89Ca4=";
+    hash = "sha256-KgQasltfoffVjCDX9s98qnZrv+VLiEffLi9FnUD5vXc=";
   };
 
   build-system = [ poetry-core ];
