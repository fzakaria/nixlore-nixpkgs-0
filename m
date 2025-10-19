From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strpdatetime: 0.4.0 -> 0.4.1
Date: Sun, 19 Oct 2025 15:56:23 +0000
Message-ID: <453554.patch.8722cfde6f2b@nixpkgs.nixlore.dev>
In-Reply-To: <453554@nixpkgs.nixlore.dev>
References: <453554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453554/commits/8722cfde6f2bb25daaf21f070c34447dc4f74363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strpdatetime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strpdatetime/default.nix b/pkgs/development/python-modules/strpdatetime/default.nix
index 4980f4e1cb61..39322938e73f 100644
--- a/pkgs/development/python-modules/strpdatetime/default.nix
+++ b/pkgs/development/python-modules/strpdatetime/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "strpdatetime";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "strpdatetime";
     tag = "v${version}";
-    hash = "sha256-a+KUM9gQAcNg3ju+YyQXafDlADYCV6B+Wy7EBtcO3S4=";
+    hash = "sha256-p/iLq+x+dRW2QPva/VEA9emtxb0k3hnL91l1itTsYSc=";
   };
 
   build-system = [ hatchling ];
