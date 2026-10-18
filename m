From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.besen: 0.6.1 -> 0.8.0
Date: Sun, 18 Oct 2026 09:51:15 +0000
Message-ID: <575547.patch.451eeb284260@nixpkgs.nixlore.dev>
In-Reply-To: <575547@nixpkgs.nixlore.dev>
References: <575547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575547/commits/451eeb284260f6061f0213c65f177cd0a7f83174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/besen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/besen/default.nix b/pkgs/development/python-modules/besen/default.nix
index 8dca4e4e7347..1715ea5abeab 100644
--- a/pkgs/development/python-modules/besen/default.nix
+++ b/pkgs/development/python-modules/besen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "besen";
-  version = "0.6.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moryoav";
     repo = "py-besen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wj525BEtN/1nG7hKzGBQB1v+npgPg4FSTPvWNMN5mFw=";
+    hash = "sha256-qrRdADqIaqnisSqm6E5NLEcJVW8/bDEZwVGCKw7K5OU=";
   };
 
   build-system = [ setuptools ];
