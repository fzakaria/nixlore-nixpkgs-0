From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifelines: 0.30.2 -> 0.30.3
Date: Thu, 12 Mar 2026 18:03:55 +0000
Message-ID: <499331.patch.fd40edff8583@nixpkgs.nixlore.dev>
In-Reply-To: <499331@nixpkgs.nixlore.dev>
References: <499331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499331/commits/fd40edff8583fcd9f708171555b70d7d1ec139ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lifelines/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
index c8c83e99d44d..5dc23300bf67 100644
--- a/pkgs/development/python-modules/lifelines/default.nix
+++ b/pkgs/development/python-modules/lifelines/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "lifelines";
-  version = "0.30.2";
+  version = "0.30.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CamDavidsonPilon";
     repo = "lifelines";
     tag = "v${version}";
-    hash = "sha256-g7XgUxKBn5T0RTOXYFwL1Jum4QelhDJ9bZTafboxjtA=";
+    hash = "sha256-A9MsQN/JGCQ4cYNIZI5LBKpRb44uI/SM8eT4/nKpsXQ=";
   };
 
   build-system = [ setuptools ];
