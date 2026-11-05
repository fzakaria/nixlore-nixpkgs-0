From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whichllm: 0.5.21 -> 0.6.4
Date: Thu, 05 Nov 2026 09:33:44 +0000
Message-ID: <583537.patch.010188fffe93@nixpkgs.nixlore.dev>
In-Reply-To: <583537@nixpkgs.nixlore.dev>
References: <583537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583537/commits/010188fffe9364cb60cc71dc156f86beb1532f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index f948d0e752d2..792b61d36f5a 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whichllm";
-  version = "0.5.21";
+  version = "0.6.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Andyyyy64";
     repo = "whichllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ctW4juGOijAdUMmOTdioq+RNX6n5QXpx84Z5nfDcRc=";
+    hash = "sha256-D+tOuC4alYVakx01dj4Wz9cHi6LMK924FY53UxGM0vk=";
   };
 
   build-system = with python3Packages; [ hatchling ];
