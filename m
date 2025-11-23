From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-gen-files: 0.5.0 -> 0.6.0
Date: Sun, 23 Nov 2025 21:25:44 +0000
Message-ID: <464384.patch.2b91ff5c5d75@nixpkgs.nixlore.dev>
In-Reply-To: <464384@nixpkgs.nixlore.dev>
References: <464384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464384/commits/2b91ff5c5d75395ad60e2c5dc710c682448e0bfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-gen-files/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-gen-files/default.nix b/pkgs/development/python-modules/mkdocs-gen-files/default.nix
index 67fb28dadc4c..ac28f55038d0 100644
--- a/pkgs/development/python-modules/mkdocs-gen-files/default.nix
+++ b/pkgs/development/python-modules/mkdocs-gen-files/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-gen-files";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "mkdocs-gen-files";
     tag = "v${version}";
-    hash = "sha256-nRRdY7/en42s4PmHH+9vccRIl4pIp1F/Ka1bYvSHpBw=";
+    hash = "sha256-9mOLRZZugaGCWR/Ms9z8CTvDp8QgAiGcKqiB/LGTApk=";
   };
 
   build-system = [
