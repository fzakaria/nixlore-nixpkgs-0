From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmpen: 1.1.4 -> 1.1.6
Date: Sun, 25 Oct 2026 02:07:32 +0000
Message-ID: <578600.patch.f87b652ddca6@nixpkgs.nixlore.dev>
In-Reply-To: <578600@nixpkgs.nixlore.dev>
References: <578600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578600/commits/f87b652ddca666dc0dcc6199951faff485cacf71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/affolter-engineering/snmpen/compare/1.1.4...1.1.6

Changelog: https://github.com/affolter-engineering/snmpen/blob/refs/tags/1.1.6/CHANGELOG.md
---
 pkgs/by-name/sn/snmpen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snmpen/package.nix b/pkgs/by-name/sn/snmpen/package.nix
index cc2f2f634b1f..d381c25dc940 100644
--- a/pkgs/by-name/sn/snmpen/package.nix
+++ b/pkgs/by-name/sn/snmpen/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "snmpen";
-  version = "1.1.4";
+  version = "1.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "affolter-engineering";
     repo = "snmpen";
     tag = finalAttrs.version;
-    hash = "sha256-4/QLPq4td2o17lIhktl5aVKz5esWibVoVm8OdVIxWmM=";
+    hash = "sha256-VIHDvkXh3miZtcpa4cKBLk6brxszdKCjxJAirfu9tbA=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
