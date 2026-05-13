From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blurhash: 1.1.5 -> 1.1.5-pub-2
Date: Wed, 13 May 2026 08:03:38 +0000
Message-ID: <519686.patch.0f51026ceb75@nixpkgs.nixlore.dev>
In-Reply-To: <519686@nixpkgs.nixlore.dev>
References: <519686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519686/commits/0f51026ceb75ba761224cdd37798c223ebdf6ae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blurhash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blurhash/default.nix b/pkgs/development/python-modules/blurhash/default.nix
index 17e331f77e0c..3fbec9d98ff8 100644
--- a/pkgs/development/python-modules/blurhash/default.nix
+++ b/pkgs/development/python-modules/blurhash/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "blurhash";
-  version = "1.1.5";
+  version = "1.1.5-pub-2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "blurhash-python";
     tag = "v${version}";
-    hash = "sha256-lTPn2GTD7eQ9XkZyuttFqEvNgzcx6b7OdeMc5WOXrJs=";
+    hash = "sha256-bORzsgM7H57TONwP2vhCxcDrlYzfPBigevzYxAOZJdY=";
   };
 
   build-system = [ setuptools ];
