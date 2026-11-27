From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywaze: 1.2.5 -> 1.2.6
Date: Fri, 27 Nov 2026 20:39:09 +0000
Message-ID: <594335.patch.a0ccf0524901@nixpkgs.nixlore.dev>
In-Reply-To: <594335@nixpkgs.nixlore.dev>
References: <594335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594335/commits/a0ccf0524901f52a4345a003f08d7de953a38947
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywaze/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywaze/default.nix b/pkgs/development/python-modules/pywaze/default.nix
index e713379befe5..24b85f753419 100644
--- a/pkgs/development/python-modules/pywaze/default.nix
+++ b/pkgs/development/python-modules/pywaze/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywaze";
-  version = "1.2.5";
+  version = "1.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eifinger";
     repo = "pywaze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fr8hDYpFoCZkYFG89u15qLWGz/4doL7BNrqTzn4cTqw=";
+    hash = "sha256-kOXr2BnGJZ+UegaNcvhsiUvHeL8Ap9bGtqvefpsmf9o=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
