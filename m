From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.readerwriterlock: 1.0.9 -> 1.0.10
Date: Sun, 18 Oct 2026 13:13:29 +0000
Message-ID: <575602.patch.709b43d4e02a@nixpkgs.nixlore.dev>
In-Reply-To: <575602@nixpkgs.nixlore.dev>
References: <575602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575602/commits/709b43d4e02ab7711b4b5c2ab763f081b3385797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/readerwriterlock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/readerwriterlock/default.nix b/pkgs/development/python-modules/readerwriterlock/default.nix
index 68ebefb26605..868539378c01 100644
--- a/pkgs/development/python-modules/readerwriterlock/default.nix
+++ b/pkgs/development/python-modules/readerwriterlock/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "readerwriterlock";
-  version = "1.0.9";
+  version = "1.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elarivie";
     repo = "pyReaderWriterLock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8FC+4aDgGpF1BmOdlkFtMy7OfWdSmvn9fjKXSmmeJlg=";
+    hash = "sha256-fPKO2SKbfVVFhlJaSeRicHuAaemBY3pcwa1kKLfKdAE=";
   };
 
   build-system = [ setuptools ];
