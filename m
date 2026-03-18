From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rflink: 0.0.67 -> 0.0.68
Date: Wed, 18 Mar 2026 07:59:16 +0000
Message-ID: <500952.patch.63037a8f47d1@nixpkgs.nixlore.dev>
In-Reply-To: <500952@nixpkgs.nixlore.dev>
References: <500952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500952/commits/63037a8f47d1212aa82e92d2cece7fe8429f0b7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rflink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rflink/default.nix b/pkgs/development/python-modules/rflink/default.nix
index 3f2f3af9ebda..3fdd5edf4a78 100644
--- a/pkgs/development/python-modules/rflink/default.nix
+++ b/pkgs/development/python-modules/rflink/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rflink";
-  version = "0.0.67";
+  version = "0.0.68";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aequitas";
     repo = "python-rflink";
     tag = version;
-    hash = "sha256-LAmn9/l+J++CvRa5gypuoQ41mZVSoVqbPpbqVSP6CN4=";
+    hash = "sha256-0mMBZYN3xzRotVuLw2HgzSVhsXUv531x3i97B2lI5KE=";
   };
 
   build-system = [ setuptools ];
