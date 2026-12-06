From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-bigtable: 2.50.2 -> 2.51.1
Date: Sun, 06 Dec 2026 22:30:53 +0000
Message-ID: <598490.patch.8a280f463de6@nixpkgs.nixlore.dev>
In-Reply-To: <598490@nixpkgs.nixlore.dev>
References: <598490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598490/commits/8a280f463de6a4fed04f92e06e31ed40a96803f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigtable/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
index 5e58a5a9debb..479d4a796888 100644
--- a/pkgs/development/python-modules/google-cloud-bigtable/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-bigtable";
-  version = "2.50.2";
+  version = "2.51.1";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-bigtable-v${version}";
-    hash = "sha256-JFfLSMoa6gxREaG25oauufAyHq53SwtqPgWlB5KVebA=";
+    hash = "sha256-a19pjYs296/fuCMtrm/cYjET7Z3nnmAj11BYiHQRe5U=";
   };
 
   sourceRoot = "${src.name}/packages/google-cloud-bigtable";
