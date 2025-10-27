From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ebooklib: 0.19 -> 0.20
Date: Mon, 27 Oct 2025 13:20:41 +0000
Message-ID: <456201.patch.c7b09a900712@nixpkgs.nixlore.dev>
In-Reply-To: <456201@nixpkgs.nixlore.dev>
References: <456201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456201/commits/c7b09a90071222d9b1d4110e24e1bbad96fe3db5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ebooklib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
index a253169235be..a39d7b0f35c0 100644
--- a/pkgs/development/python-modules/ebooklib/default.nix
+++ b/pkgs/development/python-modules/ebooklib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ebooklib";
-  version = "0.19";
+  version = "0.20";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "aerkalov";
     repo = "ebooklib";
     tag = "v${version}";
-    hash = "sha256-al5iSw3sIIjIYRZPrYgbBQ7V324f6OTxmtrnoOHafSQ=";
+    hash = "sha256-XrciVPaVU8tKhgNMJdN4uwGJT36iccyF8QMj/shSahw=";
   };
 
   propagatedBuildInputs = [
