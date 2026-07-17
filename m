From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] razer-cli: 2.3.0 -> 2.3.1
Date: Fri, 17 Jul 2026 09:46:45 +0000
Message-ID: <542891.patch.4079c662ce0b@nixpkgs.nixlore.dev>
In-Reply-To: <542891@nixpkgs.nixlore.dev>
References: <542891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542891/commits/4079c662ce0baa053b3427c86b1315afb1c6c303
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/razer-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
index f35d5bbb9b45..aee7818fcec4 100644
--- a/pkgs/by-name/ra/razer-cli/package.nix
+++ b/pkgs/by-name/ra/razer-cli/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "razer-cli";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lolei";
     repo = "razer-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uwTqDCYmG/5dyse0tF/CPG+9SlThyRyeHJ0OSBpcQio=";
+    hash = "sha256-cxBzf7gDJB3B5TXH5H65P4zTXmbSj8mD0Li2OHxajyQ=";
   };
 
   build-system = with python3.pkgs; [
