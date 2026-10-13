From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] razer-cli: 2.3.1 -> 2.3.2
Date: Tue, 13 Oct 2026 23:26:08 +0000
Message-ID: <573822.patch.e563b9fb9cb6@nixpkgs.nixlore.dev>
In-Reply-To: <573822@nixpkgs.nixlore.dev>
References: <573822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573822/commits/e563b9fb9cb67fc312add421fb74c75853d339e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/razer-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
index aee7818fcec4..88be3b50aa49 100644
--- a/pkgs/by-name/ra/razer-cli/package.nix
+++ b/pkgs/by-name/ra/razer-cli/package.nix
@@ -10,14 +10,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "razer-cli";
-  version = "2.3.1";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lolei";
     repo = "razer-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cxBzf7gDJB3B5TXH5H65P4zTXmbSj8mD0Li2OHxajyQ=";
+    hash = "sha256-dVqICfCYwUaPU3/5+n3texmBLejv4GE+x4F0q/ZKPd8=";
   };
 
   build-system = with python3.pkgs; [
