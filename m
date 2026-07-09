From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmpen: 1.1.3 -> 1.1.4
Date: Thu, 09 Jul 2026 13:30:24 +0000
Message-ID: <539993.patch.278112d63f17@nixpkgs.nixlore.dev>
In-Reply-To: <539993@nixpkgs.nixlore.dev>
References: <539993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539993/commits/278112d63f17401728b29e16647a032ff2315fa2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabaff/snmpen/compare/1.1.3...1.1.4

Changelog: https://github.com/affolter-engineering/snmpen/blob/refs/tags/1.1.4/CHANGELOG.md
---
 pkgs/by-name/sn/snmpen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snmpen/package.nix b/pkgs/by-name/sn/snmpen/package.nix
index 69831d510718..db64fee7a250 100644
--- a/pkgs/by-name/sn/snmpen/package.nix
+++ b/pkgs/by-name/sn/snmpen/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "snmpen";
-  version = "1.1.3";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabaff";
     repo = "snmpen";
     tag = finalAttrs.version;
-    hash = "sha256-XJP+f5Ahizxgk80B0896sbE6JeNB0Bm7aafwJsFaHYY=";
+    hash = "sha256-4/QLPq4td2o17lIhktl5aVKz5esWibVoVm8OdVIxWmM=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
