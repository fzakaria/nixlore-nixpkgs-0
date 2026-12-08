From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whichllm: 0.6.9 -> 0.6.10
Date: Tue, 08 Dec 2026 18:40:01 +0000
Message-ID: <599527.patch.e867b5b28a5a@nixpkgs.nixlore.dev>
In-Reply-To: <599527@nixpkgs.nixlore.dev>
References: <599527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599527/commits/e867b5b28a5a1fdf5017da55ab4f29ab8d614903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 266db22f7a4a..73a52af6625e 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whichllm";
-  version = "0.6.9";
+  version = "0.6.10";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Andyyyy64";
     repo = "whichllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aCIFHaSVLNfP0q1A2sWlHO/k2Z7+s2iaG0SaEPjzldw=";
+    hash = "sha256-Kw0tLvNx/KGJxqTCgnnCWVthfURqbSNlkuZIuR8acs4=";
   };
 
   build-system = with python3Packages; [ hatchling ];
