From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] aws-sam-cli: 1.169.0 -> 1.172.1
Date: Sun, 29 Nov 2026 07:31:52 +0000
Message-ID: <594924.patch.8322ec13d2a1@nixpkgs.nixlore.dev>
In-Reply-To: <594924@nixpkgs.nixlore.dev>
References: <594924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594924/commits/8322ec13d2a1db619aeb3b58e24638a139794ba8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98b3a40b7ffc62fb3612da4b22452f1ec43764dd)
---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 6d991b6f7aaf..2c32c42c2e8f 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -12,14 +12,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.169.0";
+  version = "1.172.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sam-cli";
     tag = "v${version}";
-    hash = "sha256-9zTJ1oVOrFH9P3AUb6W6s39AMBpsN3bWrgNzKSZSB/U=";
+    hash = "sha256-PWd3CQ4bOk+JIgxFzLWjo0zJjqkYBTlahgsBwvVPyJU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
