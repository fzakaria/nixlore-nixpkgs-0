From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: 4.5.5 -> 4.5.7
Date: Sun, 13 Sep 2026 11:41:43 +0000
Message-ID: <562861.patch.7fc05ab667e8@nixpkgs.nixlore.dev>
In-Reply-To: <562861@nixpkgs.nixlore.dev>
References: <562861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562861/commits/7fc05ab667e8a44e133c8fa37a79d8ffdb584977
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsume/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
index 56c31bccc45e..ae24b2983c6b 100644
--- a/pkgs/by-name/aw/awsume/package.nix
+++ b/pkgs/by-name/aw/awsume/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "awsume";
-  version = "4.5.5";
+  version = "4.5.7";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "trek10inc";
     repo = "awsume";
     tag = finalAttrs.version;
-    hash = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
+    hash = "sha256-UTwqu2czo2ASql18dj0qwPGmKCF0QxVqyX7PZMWRUeg=";
   };
 
   env.AWSUME_SKIP_ALIAS_SETUP = 1;
