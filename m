From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xenomapper: drop unneeded statistics dependency
Date: Sun, 30 Aug 2026 10:39:47 +0000
Message-ID: <557971.patch.60e2e5f07698@nixpkgs.nixlore.dev>
In-Reply-To: <557971@nixpkgs.nixlore.dev>
References: <557971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557971/commits/60e2e5f07698e0523bed2a54eca8a7c5f3641787
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenomapper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xe/xenomapper/package.nix b/pkgs/by-name/xe/xenomapper/package.nix
index bfb24b7dfeea..0cac135be760 100644
--- a/pkgs/by-name/xe/xenomapper/package.nix
+++ b/pkgs/by-name/xe/xenomapper/package.nix
@@ -18,8 +18,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [ statistics ];
-
   pythonImportsCheck = [
     "xenomapper.xenomapper"
     "xenomapper.mappability"
