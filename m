From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 64.1 -> 65.0
Date: Tue, 04 Aug 2026 17:49:30 +0000
Message-ID: <549228.patch.562b1b1a38dd@nixpkgs.nixlore.dev>
In-Reply-To: <549228@nixpkgs.nixlore.dev>
References: <549228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549228/commits/562b1b1a38dd95c3770d02c59e445e60100624d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 65e998ba9d05..72dd3b5884f8 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -34,13 +34,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "64.1";
+  version = "65.0";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-RwH2XLY9PmyDvIYu3Wr2qL89ErJBfC58i0jHLLNnKJQ=";
+    hash = "sha256-Gt8YUM9e28DAPRhCVE77KTuD9e05a5FV7pUesDnx/Qg=";
   };
 
   patches = [
