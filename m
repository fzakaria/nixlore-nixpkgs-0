From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watermark: 2.5.1 -> 2.6.0
Date: Tue, 23 Dec 2025 17:09:55 +0000
Message-ID: <473620.patch.160ed8799d01@nixpkgs.nixlore.dev>
In-Reply-To: <473620@nixpkgs.nixlore.dev>
References: <473620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473620/commits/160ed8799d017515246585dc82fa1e5deb1530fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watermark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
index 304404668496..5c94535e5347 100644
--- a/pkgs/development/python-modules/watermark/default.nix
+++ b/pkgs/development/python-modules/watermark/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "watermark";
-  version = "2.5.1";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rasbt";
     repo = "watermark";
     tag = "v${version}";
-    hash = "sha256-vHnXPGHPQz6+y2ZvfmUouL/3JlATGo4fmZ8AIk+bNEU=";
+    hash = "sha256-WeHMzSt4HUJZ9M9/Yu1h3VB5GuD/I9x+v6VyUhsmFhU=";
   };
 
   build-system = [ setuptools ];
