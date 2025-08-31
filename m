From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bubblemail: 1.9 -> 1.10
Date: Sun, 31 Aug 2025 10:41:41 +0000
Message-ID: <438856.patch.79ac265c33a9@nixpkgs.nixlore.dev>
In-Reply-To: <438856@nixpkgs.nixlore.dev>
References: <438856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438856/commits/79ac265c33a951a40321508182d4050e881dea02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bubblemail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bubblemail/package.nix b/pkgs/by-name/bu/bubblemail/package.nix
index efc2576b5710..fa7fc6adf6fb 100644
--- a/pkgs/by-name/bu/bubblemail/package.nix
+++ b/pkgs/by-name/bu/bubblemail/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bubblemail";
-  version = "1.9";
+  version = "1.10";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "razer";
     repo = "bubblemail";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eXEFBLo7CbLRlnI2nr7qWAdLUKe6PLQJ78Ho8MP9ShY=";
+    sha256 = "sha256-RWRaw325LYHfpDpgjUqUVAHlbS8Yc6uw1BM8gPW0VQ8=";
   };
 
   buildInputs = [
