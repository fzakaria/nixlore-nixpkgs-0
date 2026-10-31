From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mastodon-py: 2.3.3 -> 2.4.0
Date: Sat, 31 Oct 2026 01:26:18 +0000
Message-ID: <581217.patch.6228d824a6ed@nixpkgs.nixlore.dev>
In-Reply-To: <581217@nixpkgs.nixlore.dev>
References: <581217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581217/commits/6228d824a6ed84674c013fc9e2f35faa5027cd79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mastodon-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index 67813e5f6259..94bbace9771b 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "mastodon-py";
-  version = "2.3.3";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "Mastodon.py";
     tag = "v${version}";
-    hash = "sha256-c0AHqqb9nBKKccoEPx/jsUm4szGP/CEdBYQbFEAdEF4=";
+    hash = "sha256-6xRGSuGCX169c5jDOu/NXNUkimMp80xNKB1cf51pPZA=";
   };
 
   build-system = [ setuptools ];
