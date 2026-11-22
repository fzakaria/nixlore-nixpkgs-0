From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-delete-merged-branches: 7.7.0 -> 7.7.1
Date: Sun, 22 Nov 2026 17:05:32 +0000
Message-ID: <591783.patch.d10914ef86b2@nixpkgs.nixlore.dev>
In-Reply-To: <591783@nixpkgs.nixlore.dev>
References: <591783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591783/commits/d10914ef86b2f84cbe2851cef1ad6118cd07b6b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-delete-merged-branches/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-delete-merged-branches/package.nix b/pkgs/by-name/gi/git-delete-merged-branches/package.nix
index d5b828f60708..dee2e5cd29d0 100644
--- a/pkgs/by-name/gi/git-delete-merged-branches/package.nix
+++ b/pkgs/by-name/gi/git-delete-merged-branches/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-delete-merged-branches";
-  version = "7.7.0";
+  version = "7.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hartwork";
     repo = "git-delete-merged-branches";
     tag = finalAttrs.version;
-    sha256 = "sha256-Ddhh6op88zjcDhjlZfCyUSY0xtkaGNjUN+R23mChNmU=";
+    sha256 = "sha256-HeKQ8e4eshu5XE6Cmq9qBXumjgDZp8c1RtL8SMLVlbI=";
   };
 
   build-system = with python3Packages; [ setuptools ];
