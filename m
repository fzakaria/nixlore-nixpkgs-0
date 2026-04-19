From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.milc: 1.10.0 -> 2.1.0
Date: Sun, 19 Apr 2026 13:21:26 +0000
Message-ID: <511393.patch.5eca198fe134@nixpkgs.nixlore.dev>
In-Reply-To: <511393@nixpkgs.nixlore.dev>
References: <511393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511393/commits/5eca198fe13422bdef7109c11a36abda25794555
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/milc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
index 6fc0129008ad..b0cfe005f5c2 100644
--- a/pkgs/development/python-modules/milc/default.nix
+++ b/pkgs/development/python-modules/milc/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "milc";
-  version = "1.10.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clueboard";
     repo = "milc";
     tag = version;
-    hash = "sha256-zy62VjtoNhl5hXywJO1p9rO19YAJeKOg+NkfCfgn1Xs=";
+    hash = "sha256-23Iffw/1mPWrg0KIITZ+KkumLKQ9l7jh59b/5yQNu5E=";
   };
 
   postPatch = ''
