From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.35 -> 2.2.39
Date: Fri, 06 Nov 2026 11:39:31 +0000
Message-ID: <583978.patch.98c8862ea29b@nixpkgs.nixlore.dev>
In-Reply-To: <583978@nixpkgs.nixlore.dev>
References: <583978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583978/commits/98c8862ea29b52fab3e988c9841eb94fce424c46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 175240bc8dbb..b7cba08bf023 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.35";
+  version = "2.2.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-QreuO/k9vVT/cYWdmvfESO+CneRNTr1sKEwlcDcrPzY=";
+    hash = "sha256-OqLQVZD4WVB4GqYlrGRG5HD4DMXAIvLk/aewP3N3g+A=";
   };
 
   build-system = [ setuptools ];
