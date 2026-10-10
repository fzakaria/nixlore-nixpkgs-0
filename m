From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bibtexparser_2: 2.0.1 -> 2.1.0
Date: Sat, 10 Oct 2026 16:23:47 +0000
Message-ID: <572539.patch.5c5b1cf6f0ef@nixpkgs.nixlore.dev>
In-Reply-To: <572539@nixpkgs.nixlore.dev>
References: <572539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572539/commits/5c5b1cf6f0ef92a252b785fdebcda55fd246ea40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bibtexparser/2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bibtexparser/2.nix b/pkgs/development/python-modules/bibtexparser/2.nix
index fff62206c9be..f7d76c35de93 100644
--- a/pkgs/development/python-modules/bibtexparser/2.nix
+++ b/pkgs/development/python-modules/bibtexparser/2.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "bibtexparser";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sciunto-org";
     repo = "python-bibtexparser";
     tag = "v${version}";
-    hash = "sha256-m/ISlU30R5mLFuzZ+DguG/sZ3TpMGM5Ng1ufnhjdifM=";
+    hash = "sha256-ZapMA1x+DUjZuq7RAK3pADuPJuvWXyEuDBfLcEf+Z7Q=";
   };
 
   build-system = [ setuptools ];
