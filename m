From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.django-vtasks: 2.1.1 -> 2.1.2
Date: Wed, 01 Jul 2026 21:36:11 +0000
Message-ID: <537581.patch.8adafc6f3572@nixpkgs.nixlore.dev>
In-Reply-To: <537581@nixpkgs.nixlore.dev>
References: <537581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537581/commits/8adafc6f3572ac454077ab7570fdbfcb05a21a73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/glitchtip/django-vtasks/-/releases/v2.1.2
Diff: https://gitlab.com/glitchtip/django-vtasks/-/compare/v2.1.1...v2.1.2
(cherry picked from commit 2606a235af555f170d1564b67a6b7354318a81ba)
---
 pkgs/development/python-modules/django-vtasks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
index d890b5894ef3..f582ae5992e9 100644
--- a/pkgs/development/python-modules/django-vtasks/default.nix
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "django-vtasks";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vtasks";
     tag = "v${version}";
-    hash = "sha256-f9x6atPMYgQQ/jpCJdDj33l+mhyei+6IWi4bqqVWxU8=";
+    hash = "sha256-L2desiA5ZSdW6KcWuJ4UmtqDVuvAFeRplLgJex7inVM=";
   };
 
   postPatch = ''
