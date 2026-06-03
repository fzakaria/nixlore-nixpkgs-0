From: "ketal" <k@ketal.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m-cli: 2.0.7 -> 2.0.9
Date: Wed, 03 Jun 2026 06:22:53 +0000
Message-ID: <527426.patch.ec6764f25a0d@nixpkgs.nixlore.dev>
In-Reply-To: <527426@nixpkgs.nixlore.dev>
References: <527426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527426/commits/ec6764f25a0d8c8898e5d7a88f4cd7212dc44ddb
X-GitHub-Login: keta1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/m-/m-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m-/m-cli/package.nix b/pkgs/by-name/m-/m-cli/package.nix
index a50fc8c9938f..3c82bf7b797f 100644
--- a/pkgs/by-name/m-/m-cli/package.nix
+++ b/pkgs/by-name/m-/m-cli/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "m-cli";
-  version = "2.0.7";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "rgcr";
     repo = "m-cli";
     tag = "v${version}";
-    sha256 = "sha256-a/X7HaShb8mXJIYtTDxEPN4DcskUDourRFgHnOXksYM=";
+    sha256 = "sha256-Esq7ECkl34L+hk5jGS3pTmUu9vnI9hfn0Q+w0/AbvgY=";
   };
 
   dontBuild = true;
