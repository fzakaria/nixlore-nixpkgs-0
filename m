From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.mediafile: 0.16.0 -> 0.16.2
Date: Mon, 20 Apr 2026 06:47:16 +0000
Message-ID: <511663.patch.3eae111e1d43@nixpkgs.nixlore.dev>
In-Reply-To: <511663@nixpkgs.nixlore.dev>
References: <511663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511663/commits/3eae111e1d430af0ad7ef99571f93aa1823a1701
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/mediafile/compare/v0.16.0...v0.16.2

Changelog: https://github.com/beetbox/mediafile/releases/tag/v0.16.2
---
 pkgs/development/python-modules/mediafile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
index 480141933fc0..97eb19629750 100644
--- a/pkgs/development/python-modules/mediafile/default.nix
+++ b/pkgs/development/python-modules/mediafile/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mediafile";
-  version = "0.16.0";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "mediafile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GKEm2LKR3F9uy3FdhvpLPE9Auca8+40Zp53yaLk45XE=";
+    hash = "sha256-H7WVA5JF6bmKCLV0siGt8Jp+WE1q8z4aQrugOUW06K0=";
   };
 
   build-system = [ poetry-core ];
