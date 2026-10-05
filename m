From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-machete: 3.46.0 -> 3.46.1
Date: Mon, 05 Oct 2026 01:39:45 +0000
Message-ID: <570345.patch.b3dee9c76714@nixpkgs.nixlore.dev>
In-Reply-To: <570345@nixpkgs.nixlore.dev>
References: <570345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570345/commits/b3dee9c76714c69ab89a46c26f16ab98cf4d5ec4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-machete/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-machete/package.nix b/pkgs/by-name/gi/git-machete/package.nix
index 9dd776f6999b..d3f7c2de70b8 100644
--- a/pkgs/by-name/gi/git-machete/package.nix
+++ b/pkgs/by-name/gi/git-machete/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "git-machete";
-  version = "3.46.0";
+  version = "3.46.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "virtuslab";
     repo = "git-machete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qn4MwgfBZ1yiVYKmv6wHyiJKLJXbnWTzmJVSXxeUPIA=";
+    hash = "sha256-Tc/6ybH67Dg8nWI7QYwq4qBrlUGI0DApIdY/M79U4PY=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
