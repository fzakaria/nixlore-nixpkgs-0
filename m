From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaggle: 2.2.4 -> 2.2.5
Date: Fri, 27 Nov 2026 14:36:53 +0000
Message-ID: <594203.patch.f166e8ab6186@nixpkgs.nixlore.dev>
In-Reply-To: <594203@nixpkgs.nixlore.dev>
References: <594203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594203/commits/f166e8ab6186c23abeb40b38fc1ffead90b78c1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index f764317a600a..6d55cbba847f 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kaggle";
-  version = "2.2.4";
+  version = "2.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kaggle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G/9Z6sLapCoM1LLavn/y3jAsJeOBLnf7xL1ffixazPM=";
+    hash = "sha256-Ib63oB9wG3kGkkbdv30oYLERKWFRvpC+QuCpVDD6DfA=";
   };
 
   build-system = [ hatchling ];
