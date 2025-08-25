From: "Michael Barney, Jr" <mbarneyme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-sam-cli: 1.35.0 -> 1.43.0
Date: Mon, 25 Aug 2025 15:34:44 +0000
Message-ID: <436803.patch.60c8e1e139ca@nixpkgs.nixlore.dev>
In-Reply-To: <436803@nixpkgs.nixlore.dev>
References: <436803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436803/commits/60c8e1e139ca0d0db34a297d1398bf366ec1bf31
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sam-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-sam-cli/package.nix b/pkgs/by-name/aw/aws-sam-cli/package.nix
index 7c369c80a931..9b4e30277552 100644
--- a/pkgs/by-name/aw/aws-sam-cli/package.nix
+++ b/pkgs/by-name/aw/aws-sam-cli/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.135.0";
+  version = "1.143.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sam-cli";
     tag = "v${version}";
-    hash = "sha256-ccYpEznuU6d7gDyrDiuUmvdCJutXI7SAH2PH9Vdq8Fs=";
+    hash = "sha256-QnJQ45ucziHmOkQdAT29szOljBExiIXZ2zvhiKYXBxI=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
