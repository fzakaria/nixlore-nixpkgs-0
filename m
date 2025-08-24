From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stups-cli-support: 1.1.20 -> 1.1.22
Date: Sun, 24 Aug 2025 03:46:23 +0000
Message-ID: <436349.patch.4c8227f166c2@nixpkgs.nixlore.dev>
In-Reply-To: <436349@nixpkgs.nixlore.dev>
References: <436349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436349/commits/4c8227f166c23505ebd1931e325595a371a4ac49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-cli-support/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
index 7b37464a69be..1f8247b6bd21 100644
--- a/pkgs/development/python-modules/stups-cli-support/default.nix
+++ b/pkgs/development/python-modules/stups-cli-support/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "stups-cli-support";
-  version = "1.1.20";
+  version = "1.1.22";
   pyproject = true;
   disabled = !isPy3k;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "zalando-stups";
     repo = "stups-cli-support";
     rev = version;
-    sha256 = "1r6g29gd009p87m8a6wv4rzx7f0564zdv67qz5xys4wsgvc95bx0";
+    sha256 = "sha256-/UsQzV1Ljd+K8AIj55UmiVXAshX+rUbYxFeSK7YGgn8=";
   };
 
   build-system = [ setuptools ];
