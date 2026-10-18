From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.viaggiatreno-ha: 0.2.4 -> 0.2.5
Date: Sun, 18 Oct 2026 09:02:26 +0000
Message-ID: <575534.patch.a32d7f7cc9d7@nixpkgs.nixlore.dev>
In-Reply-To: <575534@nixpkgs.nixlore.dev>
References: <575534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575534/commits/a32d7f7cc9d75bafdcfac8c9c2076dd72d67ccbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viaggiatreno-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/viaggiatreno-ha/default.nix b/pkgs/development/python-modules/viaggiatreno-ha/default.nix
index 110a99362d0b..afea336a36c5 100644
--- a/pkgs/development/python-modules/viaggiatreno-ha/default.nix
+++ b/pkgs/development/python-modules/viaggiatreno-ha/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "viaggiatreno-ha";
-  version = "0.2.4";
+  version = "0.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "monga";
     repo = "viaggiatreno_ha";
     tag = "v${version}";
-    hash = "sha256-XmZVguuZK4pnAqINBWJbyAa5VesrQS6wP1jNPdWqhiQ=";
+    hash = "sha256-DHsxkj/tMgPrFtV4AlAA+W0jLTtaprNYGqG+U6FTSUk=";
   };
 
   build-system = [ setuptools ];
