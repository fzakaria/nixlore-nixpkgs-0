From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dragonmapper: 0.2.7 -> 0.3.0
Date: Sun, 24 Aug 2025 10:51:36 +0000
Message-ID: <436439.patch.5520631943d2@nixpkgs.nixlore.dev>
In-Reply-To: <436439@nixpkgs.nixlore.dev>
References: <436439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436439/commits/5520631943d2ea53d95fed5f65e9a44014ea4e84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dragonmapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dragonmapper/default.nix b/pkgs/development/python-modules/dragonmapper/default.nix
index 779ba542e9ca..2620025e6f62 100644
--- a/pkgs/development/python-modules/dragonmapper/default.nix
+++ b/pkgs/development/python-modules/dragonmapper/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dragonmapper";
-  version = "0.2.7";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsroten";
     repo = "dragonmapper";
     tag = "v${version}";
-    hash = "sha256-/02vcjcsUpQA1R1hcp34g/MSzNrKwuEyY5ERQQ5Vemw=";
+    hash = "sha256-3SRSu/9cpg2YcEuPFxBXg6KHgRSX5SiMAFbyE40m6ks=";
   };
 
   build-system = [ hatchling ];
