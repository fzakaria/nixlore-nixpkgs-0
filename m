From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lm-eval: relax datasets dependency
Date: Mon, 01 Sep 2025 22:10:52 +0000
Message-ID: <439354.patch.5bbfc4cb40fd@nixpkgs.nixlore.dev>
In-Reply-To: <439354@nixpkgs.nixlore.dev>
References: <439354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439354/commits/5bbfc4cb40fd60854de77b3fba997cad5c3fa3e6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lm-eval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index fa1830e3bd4d..5346109286e1 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -136,6 +136,8 @@ buildPythonPackage rec {
     # zeno, gptqmodel, japanese_leaderboard; all = [...];
   };
 
+  pythonRelaxDeps = [ "datasets" ];
+
   pythonImportsCheck = [ "lm_eval" ];
 
   nativeCheckInputs = [
