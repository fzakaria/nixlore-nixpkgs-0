From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maigret: 0.6.5 -> 0.6.6
Date: Mon, 21 Sep 2026 10:21:00 +0000
Message-ID: <565487.patch.dfdecc40973b@nixpkgs.nixlore.dev>
In-Reply-To: <565487@nixpkgs.nixlore.dev>
References: <565487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565487/commits/dfdecc40973b4a8b96e4a93ba8fe8191d29d786c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maigret/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index e8fa151d54f7..b4533ff06aae 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "maigret";
-  version = "0.6.5";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "maigret";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EFdF7YsDIBC36j0rV/dUhwA0VILffGB28LG5Om/1geE=";
+    hash = "sha256-9VckXDMp/66SOcM7dSNNmJW5uGmSI2HWP8Mf8H8LlKU=";
   };
 
   pythonRelaxDeps = true;
