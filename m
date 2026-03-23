From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trl: 0.24.0 -> 1.18.2
Date: Mon, 23 Mar 2026 10:37:17 +0000
Message-ID: <502510.patch.124af3180cd7@nixpkgs.nixlore.dev>
In-Reply-To: <502510@nixpkgs.nixlore.dev>
References: <502510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502510/commits/124af3180cd72275ee10120c42c998168eb746b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
index 8ab0fb06b06a..31f8ce4769a3 100644
--- a/pkgs/development/python-modules/trl/default.nix
+++ b/pkgs/development/python-modules/trl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trl";
-  version = "0.24.0";
+  version = "1.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "trl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t0wOuEKlcZzFlQeS4PYHykFsz+43hYc0gJ9u4emr8HI=";
+    hash = "sha256-VRABwKwCyy4C7NrkpYu5qPlz5aRmSc/wGq3AFtO6w34=";
   };
 
   build-system = [ setuptools ];
