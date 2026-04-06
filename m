From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awsebcli: relax fabric version
Date: Mon, 06 Apr 2026 15:15:14 +0000
Message-ID: <507293.patch.205c347345a6@nixpkgs.nixlore.dev>
In-Reply-To: <507293@nixpkgs.nixlore.dev>
References: <507293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507293/commits/205c347345a68b12926d6d4de7936b6607b4b62c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsebcli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 856a8ee7ac0b..580885fb4d06 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -41,6 +41,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "botocore"
     "colorama"
+    "fabric"
     "pathspec"
     "packaging"
     "PyYAML"
