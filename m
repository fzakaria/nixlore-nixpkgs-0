From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpylyzer: 2.2.1 -> 2.3.0b2
Date: Thu, 01 Oct 2026 10:31:52 +0000
Message-ID: <568976.patch.26ee00e79cf0@nixpkgs.nixlore.dev>
In-Reply-To: <568976@nixpkgs.nixlore.dev>
References: <568976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568976/commits/26ee00e79cf072473fb92d17d4794a5d22929d60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jpylyzer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jpylyzer/default.nix b/pkgs/development/python-modules/jpylyzer/default.nix
index 1c2a4dee72bc..a1468b0613ae 100644
--- a/pkgs/development/python-modules/jpylyzer/default.nix
+++ b/pkgs/development/python-modules/jpylyzer/default.nix
@@ -18,20 +18,20 @@ let
   testFiles = fetchFromGitHub {
     owner = "openpreserve";
     repo = "jpylyzer-test-files";
-    rev = "0290e98bae9c5480c995954d3f14b4cf0a0395ff";
-    hash = "sha256-dr3hC6dGd3HNSE4nRj1xrfFSW9cepQ1mdVH8S3YQdtw=";
+    rev = "b168336b8da57e1c422f8aaba2e5ad37236f2adc";
+    hash = "sha256-cg6Y3i2p9VQK3gDfNEyuvC8Ou01YuqItnu82V0+N2z4=";
   };
 in
 buildPythonPackage rec {
   pname = "jpylyzer";
-  version = "2.2.1";
+  version = "2.3.0b2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openpreserve";
     repo = "jpylyzer";
     rev = version;
-    hash = "sha256-P42qAks8suI/Xknwd8WAkymbGE7RApRa/a11J/V4LA0=";
+    hash = "sha256-FTkkti7NSw/pF9BH1sAKcwDbA5M8oX4Ii4+oFTUsQiE=";
   };
 
   propagatedBuildInputs = [ six ];
