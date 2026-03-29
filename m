From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smassh: 3.1.7 -> 3.2.1
Date: Sun, 29 Mar 2026 17:04:14 +0000
Message-ID: <504750.patch.983fb98da221@nixpkgs.nixlore.dev>
In-Reply-To: <504750@nixpkgs.nixlore.dev>
References: <504750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504750/commits/983fb98da2212665cbb1cd098636f53d93950c8a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smassh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
index dae7b299c80a..4e872ed019f1 100644
--- a/pkgs/by-name/sm/smassh/package.nix
+++ b/pkgs/by-name/sm/smassh/package.nix
@@ -8,17 +8,17 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "smassh";
-  version = "3.1.7";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kraanzu";
     repo = "smassh";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-i04DzsurF6sMMBHZjBOrkKKmkn6Nt6uF27QXABE3igg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4w7mkZrm8m3MA18QLRRoRF022aaQP64iUGKUWsskqDk=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [ poetry-core ];
+  nativeBuildInputs = with python3.pkgs; [ hatchling ];
 
   pythonRelaxDeps = [
     "platformdirs"
