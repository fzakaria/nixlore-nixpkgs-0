From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] awscli: 1.44.21 -> 1.45.56
Date: Wed, 29 Jul 2026 22:54:13 +0000
Message-ID: <547241.patch.5ed32fd10ae6@nixpkgs.nixlore.dev>
In-Reply-To: <547241@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241/commits/5ed32fd10ae61500f154c7759db8d6808e9d6b3b
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 7eb4ed29690a..7be575b27427 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -15,14 +15,14 @@ let
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.44.21";
+    version = "1.45.56";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "aws";
       repo = "aws-cli";
       tag = finalAttrs.version;
-      hash = "sha256-yQFK1YjehmACZGMXfMQLc5OiiIGDO08OtwFSpaRyi58=";
+      hash = "sha256-ut4VbXw3CeM7idHfM5+ENhoBzhTT62Y4kaWvX9WSnYg=";
     };
 
     pythonRelaxDeps = [
